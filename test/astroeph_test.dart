import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:astroeph/astroeph.dart';
import 'package:astroeph/src/bindings.dart' show interfaceNumber;
import 'package:astroeph/src/native.dart' show belongs;
import 'package:test/test.dart';

/// Degrees, AU or days: far below anything visible, above rounding.
const _close = 1e-9;

void near(double got, num want, String what, [double tolerance = _close]) {
  final full = want.abs() > 180 && (got - want).abs() > 180 ? 360 : 0;
  final d = ((got - want).abs() - full).abs();
  final scale = want.abs() > 1000 ? want.abs() / 1000 : 1;
  expect(d <= tolerance * scale, isTrue, reason: '$what: $got is not $want');
}

List<double> doubles(Object? list) => [
  for (final x in list as List) (x as num).toDouble(),
];

Matcher throwsCode(int code) =>
    throwsA(isA<AstroEphException>().having((e) => e.code, 'code', code));

/// The same checks as for the JavaScript packages; `reference.json` holds
/// results taken directly from the Rust library.
void main() {
  final reference =
      jsonDecode(File('test/reference.json').readAsStringSync())
          as Map<String, Object?>;
  final eph = Engine.loadBuiltIn();
  const kathmandu = Place(
    latitudeDeg: 27.7172,
    longitudeDeg: 85.324,
    heightM: 1400,
  );
  final lahiri = Zodiac.sidereal(Ayanamsha.lahiri);

  for (final chart
      in (reference['charts'] as List).cast<Map<String, Object?>>()) {
    final date = doubles(chart['date']);
    final [year, month, day, hour, minute] = [
      for (final x in date.take(5)) x.toInt(),
    ];
    final zone = (chart['zone'] as num).toDouble();
    test('chart $year-$month-$day', () {
      final t = Time.local(
        year,
        month,
        day,
        hour,
        minute,
        date[5],
        utcOffsetHours: zone,
      );
      expect([t.jd1, t.jd2], doubles(chart['time']));
      final back = t.toLocal(zone);
      expect(
        [back.year, back.month, back.day, back.hour, back.minute],
        [year, month, day, hour, minute],
      );
      near(back.second, date[5], 'second', 2e-5);

      final deltaT = eph.deltaT(t);
      near(deltaT.seconds, doubles(chart['deltaT'])[0], 'Delta T');
      near(deltaT.uncertaintyS, doubles(chart['deltaT'])[1], 'its uncertainty');

      final [latitude, longitude, height] = doubles(chart['place']);
      final place = Place(
        latitudeDeg: latitude,
        longitudeDeg: longitude,
        heightM: height,
      );
      final bodies = [
        for (final code in chart['bodies'] as List) Body(code as int),
      ];
      void compare(List<Position> got, Object? want) {
        for (final (i, p) in got.indexed) {
          final values = [
            p.longitudeDeg,
            p.latitudeDeg,
            p.distanceAu,
            p.longitudeSpeedDegDay,
            p.rightAscensionDeg,
            p.declinationDeg,
          ];
          for (final (k, x) in values.indexed) {
            // Speeds are differences over two minutes: less exact.
            near(
              x,
              doubles((want as List)[i])[k],
              '${bodies[i].name}/$k',
              k == 3 ? 1e-7 : _close,
            );
          }
          expect(p.isRetrograde, p.longitudeSpeedDegDay < 0);
        }
      }

      compare(eph.positions(bodies, t), chart['tropical']);
      compare(
        eph.positions(bodies, t, place: place, zodiac: lahiri),
        chart['lahiriFromPlace'],
      );
      for (final row in chart['lahiriHouses'] as List) {
        final [code, ...want] = doubles(row);
        final system = HouseSystem(code.toInt());
        final h = eph.houses(place, t, system, zodiac: lahiri);
        final got = [...h.cuspsDeg, h.ascendantDeg, h.mcDeg, h.vertexDeg];
        for (final (k, x) in got.indexed) {
          near(x, want[k], '${system.name} $k', 1e-8);
        }
      }
      expect((chart['ayanamshas'] as List).length, Ayanamsha.values.length);
      for (final row in chart['ayanamshas'] as List) {
        final [code, want] = doubles(row);
        final a = Ayanamsha(code.toInt());
        near(Zodiac.sidereal(a).ayanamsha(t).trueDeg, want, a.name);
      }
      final rise = eph.nextRiseSet(Body.sun, place, t, RiseSetKind.rise)!;
      final [jd1, jd2] = doubles(chart['sunrise']);
      near(rise.time.daysSince(Time(jd1, jd2)), 0, 'sunrise', 2e-8);
      final mars = eph.observe(
        Body.mars,
        t,
        from: Body.sun,
        correction: Correction.none,
        frame: Frame.eclipticJ2000,
      );
      for (final (k, x) in mars.positionKm.indexed) {
        near(x, doubles(chart['marsFromSun'])[k], 'Mars from the Sun', 1e-6);
      }
    });
  }

  test('events of 2026 and 2027', () {
    final (a, b) = (Time.utc(2026), Time.utc(2028));
    num flag(bool x) => x ? 1 : 0;
    final found = <String, List<(EventTime, List<num>)>>{
      'moonPhases': [
        for (final e in eph.moonPhases(a, b)) (e.at, [e.phase.code]),
      ],
      'seasons': [
        for (final e in eph.seasons(a, b)) (e.at, [e.season.code]),
      ],
      'mercuryStations': [
        for (final e in eph.stations(Body.mercury, a, b, zodiac: lahiri))
          (e.at, [e.longitudeDeg, flag(e.isTurningRetrograde)]),
      ],
      'marsIngresses': [
        for (final e in eph.ingresses(Body.mars, a, b, zodiac: lahiri))
          (e.at, [e.division, flag(e.isDirect)]),
      ],
      'solarEclipses': [
        for (final e in eph.solarEclipses(a, b))
          (
            e.greatest,
            [e.gamma, e.magnitude, e.saros, flag(e.centralLine != null)],
          ),
      ],
      'solarEclipsesAtKathmandu': [
        for (final e in eph.solarEclipsesAt(kathmandu, a, b))
          (e.maximum, [e.magnitude, e.sunAltitudeDeg]),
      ],
      'lunarEclipsesAtKathmandu': [
        for (final e in eph.lunarEclipsesAt(kathmandu, a, b))
          (
            e.eclipse.greatest,
            [e.eclipse.umbralMagnitude, e.moonAltitudeDeg, flag(e.isVisible)],
          ),
      ],
    };
    for (final MapEntry(key: name, value: want)
        in (reference['events'] as Map<String, Object?>).entries) {
      final rows = want as List;
      expect(found[name], hasLength(rows.length), reason: name);
      for (final (i, (at, values)) in found[name]!.indexed) {
        final [jd1, jd2, ...rest] = doubles(rows[i]);
        // A millisecond; other values change by at most 1e-5 in that time.
        near(at.time.daysSince(Time(jd1, jd2)), 0, name, 2e-8);
        for (final (k, x) in values.indexed) {
          near(x.toDouble(), rest[k], '$name $i/$k', 1e-5);
        }
      }
    }
    final total = eph.solarEclipses(a, b)[1];
    expect(total.kind, EclipseKind.total);
    expect(eph.solarEclipseCenter(total.greatest.time)!.isTotal, isTrue);
    expect(eph.solarEclipseCenter(a), isNull);
    final limits = eph.solarEclipseLimits(total.greatest.time)!;
    expect(limits.isTotal, isTrue);
    expect(limits.north!.longitudeDeg, greaterThan(limits.south!.longitudeDeg));
    expect(eph.solarEclipseLimits(a), isNull);
  });

  test('transits and constellations', () {
    final a = Time.utc(2032);
    final b = Time.utc(2033);
    final mercury = eph.transits(Body.mercury, a, b).single;
    expect(mercury.separationArcsec, closeTo(572.1, 0.1));
    expect(mercury.interior, isNotNull);
    final here = eph.transitsAt(Body.mercury, kathmandu, a, b).single;
    expect(here.isVisible, isTrue);
    expect(here.sunAltitudeBeginDeg, greaterThan(here.sunAltitudeEndDeg));
    expect(eph.transits(Body.venus, a, b), isEmpty);
    expect(
      () => eph.transits(Body.mars, a, b),
      throwsA(isA<AstroEphException>()),
    );
    final t = Time.utc(2026, 12, 10);
    expect(eph.constellation(Body.sun, t).name, 'Ophiuchus');
    expect(
      eph.constellation(Body.moon, t, place: kathmandu).abbreviation,
      hasLength(3),
    );
    expect(findConstellation(213.915, 19.182).name, 'Boötes');
  });

  test('time', () {
    final now = DateTime.utc(2026, 12, 17, 8, 30, 15, 250, 125);
    expect(Time.fromDateTime(now).toDateTime(), now);
    final old = DateTime.utc(1900, 1, 1, 6);
    expect(Time.fromDateTime(old).toDateTime(), old);
    expect(Time.utc(2026).addDays(1).toUtc().day, 2);
    expect(Time.calendar(1500, month: 2, day: 29).jd1, isPositive);
    near(
      Time.julianDate(2451545, scale: TimeScale.tt).toJulianDate(TimeScale.tt),
      2451545,
      'J2000',
    );
    expect(() => Time.utc(2026, 2, 30), throwsCode(ErrorCode.invalidDate));
  });

  test('stars and own ayanamshas', () {
    final t = Time.utc(2026);
    final spica = findStar('Chitra')!;
    expect(spica.name, 'Spica');
    expect(findStar('nothing'), isNull);
    expect(namedStars(), hasLength(1935));
    final unnamed = findStar("61 Cyg")!;
    expect([unnamed.name, unnamed.bayer], ["", "61 Cyg"]);
    near(
      eph.starPosition(spica.star, t, zodiac: lahiri).longitudeDeg,
      reference['spicaLahiri'] as num,
      'Spica',
    );
    double value(Zodiac z) => z.ayanamsha(t).trueDeg;
    double named(Ayanamsha a) => value(Zodiac.sidereal(a));
    near(
      value(Zodiac.star(spica.star, longitudeDeg: 180)),
      named(Ayanamsha.trueChitra),
      'True Chitra',
    );
    near(
      value(Zodiac.polarStar(spica.star, longitudeDeg: 180)),
      named(Ayanamsha.suryaSiddhantaChitra),
      'polar',
    );
    near(
      value(const Zodiac.linear(zeroYear: 397, arcsecPerYear: 50 + 1 / 3)),
      named(Ayanamsha.raman),
      'Raman',
      1e-6,
    );
    const own = Zodiac.custom(epochJd: 2451545, valueDeg: 20);
    near(own.ayanamsha(Time.julianDate(2451545)).meanDeg, 20, 'custom', 1e-6);
    near(value(Zodiac.tropical), 0, 'tropical');
    final star = Target.star(spica.star);
    expect(eph.altitudeAzimuth(star, kathmandu, t).altitudeDeg, lessThan(90));
    expect(
      eph.riseSet(star, kathmandu, t, t.addDays(2)),
      hasLength(greaterThan(6)),
    );
    final later = t.addDays(730);
    eph.occultations(star, t, later);
    const venus = Target.body(Body.venus);
    expect(eph.heliacalEvents(venus, kathmandu, t, later), isNotEmpty);
    eph.occultationsAt(venus, kathmandu, t, later);
  });

  test('an asteroid from its orbit', () {
    final t = Time.utc(2026);
    final o = eph.orbit(Body.ceres, t);
    final ceres = eph.smallBody(
      Elements(
        epochJd: t.toJulianDate(TimeScale.tdb),
        perihelionDistanceAu: o.perihelionDistanceAu,
        eccentricity: o.eccentricity,
        inclinationDeg: o.inclinationDeg,
        nodeDeg: o.nodeDeg,
        argPerihelionDeg: o.argPerihelionDeg,
        perihelionTimeJd: o.perihelionTimeJdTdb,
      ),
      t,
      t.addDays(100),
    );
    final later = t.addDays(60);
    near(
      eph.smallBodyPosition(ceres, later).longitudeDeg,
      eph.position(Body.ceres, later).longitudeDeg,
      'Ceres',
      1e-4,
    );
    ceres.close();
    expect(
      () => eph.smallBodyPosition(ceres, later),
      throwsCode(ErrorCode.nullPointer),
    );
  });

  test('houses, sky and the rest', () {
    final t = Time.utc(2026, 6, 1, 12);
    final h = eph.houses(kathmandu, t, HouseSystem.placidus);
    near(h.houseOf(h.cuspsDeg[6]), 7, 'house 7');
    expect(
      eph.houseSpeeds(kathmandu, t, HouseSystem.placidus).ascendantDegDay,
      greaterThan(100),
    );
    expect(
      eph.housePosition(Body.sun, kathmandu, t, HouseSystem.placidus),
      inInclusiveRange(1, 13),
    );
    expect(eph.gauquelinSector(Body.sun, kathmandu, t), lessThan(37));
    near(
      eph.siderealTime(t, kathmandu.longitudeDeg),
      h.armcDeg,
      'sidereal time',
      1e-6,
    );
    expect(eph.equationOfTime(t).abs(), lessThan(1000));
    expect(eph.appearance(Body.venus, t).magnitude, lessThan(-3));
    final set = eph.nextRiseSet(Body.sun, kathmandu, t, RiseSetKind.set)!;
    for (final (i, twilight) in Twilight.values.indexed) {
      final options = RiseSetOptions.twilight(twilight);
      final end = eph.nextRiseSet(
        Body.sun,
        kathmandu,
        t,
        RiseSetKind.set,
        options: options,
      )!;
      final altitude = eph.altitudeAzimuth(
        const Target.body(Body.sun),
        kathmandu,
        end.time,
      );
      near(altitude.altitudeDeg, -6 * (i + 1), 'twilight', 1e-3);
      expect(end.time.daysSince(set.time), isPositive);
    }
    const pole = Place(latitudeDeg: 89.9, longitudeDeg: 0);
    expect(
      () => eph.houses(pole, t, HouseSystem.placidus),
      throwsCode(ErrorCode.outOfRange),
    );
    expect(bodyFromName('true node'), Body.trueNode);
    expect(bodyFromName('apollo').code, 20001862);
    expect(const Body(20001862).name, 'Apollo');
    expect(houseSystemFromName('koch'), HouseSystem.koch);
    expect(ayanamshaFromName('lahiri'), Ayanamsha.lahiri);
    expect(libraryVersion(), matches(RegExp(r'^\d+\.\d+\.\d+$')));
    final end = t.addDays(31);
    expect(eph.closestAndFarthest(Body.moon, Body.earth, t, end), hasLength(2));
    expect(eph.nodeCrossings(Body.moon, t, end), isNotEmpty);
    expect(eph.latitudeExtremes(Body.moon, t, end), isNotEmpty);
    expect(eph.aspects(Body.moon, Body.sun, 120, t, end), isNotEmpty);
    // The great conjunction of 2020 December 21.
    final (from, to) = (Time.utc(2020, 12), Time.utc(2021));
    const three = [Body.sun, Body.jupiter, Body.saturn];
    eph.prepare(from, to);
    expect(() => eph.prepare(to, from), throwsCode(ErrorCode.outOfRange));
    expect(
      () => eph.prepare(t, t.addDays(501 * 366)),
      throwsCode(ErrorCode.outOfRange),
    );
    final great = eph.allAspects(three, [0, 90, 180], from, to).single;
    expect(
      (great.first, great.second, great.angleDeg),
      (Body.jupiter, Body.saturn, 0),
    );
    expect(great.at.time.toUtc().day, 21);
    expect(eph.allAspects([], [0], from, to), isEmpty);
    expect(eph.allAspects(three, [], from, to), isEmpty);
    expect(
      () => eph.allAspects(three, [181], from, to),
      throwsCode(ErrorCode.outOfRange),
    );
    expect(eph.longitudeCrossings(Body.moon, 100, t, end), isNotEmpty);
    final [again, ...] = eph.heliocentricCrossings(
      Body.earth,
      10,
      t,
      t.addDays(365),
    );
    near(
      eph.heliocentricLongitude(Body.earth, again.time),
      10,
      'heliocentric',
      1e-6,
    );
    final newMoon = eph
        .moonPhases(t, end)
        .firstWhere((e) => e.phase == MoonPhaseKind.newMoon);
    final evening = newMoon.at.time.addDays(1);
    expect(eph.crescent(kathmandu, evening), isNotNull);
    expect(eph.crescentOdeh(kathmandu, evening), isNotNull);
    expect(eph.solarEclipseView(kathmandu, t).kind, EclipseKind.none);
    expect(eph.lunarEclipseView(t).kind, EclipseKind.none);
  });

  test('data, errors and memory', () {
    final (:start, :end) = eph.coverage(Body.mars)!;
    expect(start.toLocal(0).year, lessThanOrEqualTo(1850));
    expect(end.toLocal(0).year, greaterThanOrEqualTo(2149));
    expect(eph.coverage(const Body(123456)), isNull);
    final before = Time.local(1200, 1, 1, 0, 0, 0, utcOffsetHours: 0);
    expect(
      () => eph.position(Body.mars, before),
      throwsCode(ErrorCode.noCoverage),
    );
    expect(
      () => eph.position(const Body(2000000099), before),
      throwsCode(ErrorCode.badCode),
    );
    expect(() => Engine.loadFile('/no/such.aeph'), throwsCode(ErrorCode.io));
    expect(
      () => Engine.loadBytes(Uint8List(10)),
      throwsCode(ErrorCode.invalidFile),
    );
    final t = Time.utc(2026);
    expect(eph.positions(const [], t), isEmpty);
    final fixed = Engine.loadBuiltIn()..setFixedDeltaT(100);
    expect(fixed.deltaT(t).seconds, 100);
    fixed
      ..setFixedDeltaT(null)
      ..setTidalAcceleration(-25.858)
      ..close()
      ..close();
    expect(
      () => fixed.position(Body.mars, t),
      throwsCode(ErrorCode.nullPointer),
    );
    for (var i = 0; i < 2000; i++) {
      // Every other one is left to the garbage collector.
      final e = Engine.loadBuiltIn();
      if (i.isEven) {
        e.close();
      }
    }
    final path = Platform.environment['AEPH_FILE'];
    if (path != null) {
      final file = Engine.loadFile(path);
      final bytes = File(path).readAsBytesSync();
      final memory = Engine.loadBytes(bytes);
      expect(file.coverage(Body.mars), memory.coverage(Body.mars));
      file
        ..addBytes(bytes)
        ..addFile(path);
    }
  });

  test('only whole numbers of the library', () {
    final t = Time.utc(2026);
    for (final wrong in [(1 << 32) + 301, -(1 << 32) + 10]) {
      final body = Body(wrong);
      expect(() => eph.position(body, t), throwsCode(ErrorCode.badCode));
      expect(
        () => eph.positions([Body.sun, body], t),
        throwsCode(ErrorCode.badCode),
      );
      expect(() => body.name, throwsCode(ErrorCode.badCode));
      expect(
        () => eph.position(
          Body.sun,
          t,
          zodiac: Zodiac.sidereal(Ayanamsha(wrong)),
        ),
        throwsCode(ErrorCode.badCode),
      );
      expect(() => Time.utc(wrong), throwsCode(ErrorCode.invalidDate));
      expect(
        () => Time.local(1990, 7, 4, wrong, 0, 0, utcOffsetHours: 0),
        throwsCode(ErrorCode.invalidDate),
      );
    }
  });

  test('dates read back in their calendar', () {
    // A birth long ago, when the Julian calendar was in use.
    final t = Time.calendar(1452, month: 4, day: 15, hour: 21, minute: 40);
    final d = t.toCalendar();
    expect([d.year, d.month, d.day, d.hour, d.minute], [1452, 4, 15, 21, 40]);
    expect(t.toCalendar(calendar: Calendar.gregorian).day, 24);
    expect(t.toLocal(0).day, 24);
    final ides = Time.calendar(-43, month: 3, day: 15, scale: TimeScale.tt);
    final e = ides.toCalendar(scale: TimeScale.tt);
    expect([e.year, e.month, e.day, e.hour, e.second], [-43, 3, 15, 0, 0]);
  });

  test('the usual air', () {
    final dusk = RiseSetOptions.twilight(Twilight.civil);
    expect([dusk.pressureHpa, dusk.temperatureC], [1010, 10]);
    Time rise(RiseSetOptions options) => eph
        .nextRiseSet(
          Body.sun,
          kathmandu,
          Time.utc(2026),
          RiseSetKind.rise,
          options: options,
        )!
        .time;
    expect(
      rise(
        const RiseSetOptions(
          refraction: Refraction.bennett,
          pressureHpa: 0,
          temperatureC: 0,
        ),
      ),
      rise(const RiseSetOptions(refraction: Refraction.bennett)),
    );
  });

  test('a library of another version is noticed', () {
    expect(belongs(() => interfaceNumber), isTrue);
    expect(belongs(() => interfaceNumber + 1), isFalse);
    expect(belongs(() => throw ArgumentError('no such function')), isFalse);
  });

  test('the compiled libraries are published, though not in git', () {
    Set<String> lines(String file) => File(file).readAsLinesSync().toSet();
    final all = lines('.gitignore');
    expect(all, contains('prebuilt/'));
    expect(lines('.pubignore'), containsAll(all.difference({'prebuilt/'})));
    expect(lines('.pubignore'), isNot(contains('prebuilt/')));
  });

  test('in other isolates', () async {
    double mars() =>
        Engine.loadBuiltIn().position(Body.mars, Time.utc(2026)).longitudeDeg;
    final there = await Future.wait([
      for (var i = 0; i < 4; i++) Isolate.run(mars),
    ]);
    expect(there.toSet(), {mars()});
  });

  test('what another isolate unpacks serves this one', () async {
    int prepare() {
      final watch = Stopwatch()..start();
      Engine.loadBuiltIn().prepare(Time.utc(1961), Time.utc(2011));
      return watch.elapsedMicroseconds;
    }

    final there = await Isolate.run(prepare);
    final here = prepare();
    expect(here, lessThan(there / 3), reason: '$there µs there, $here here');
  });
}
