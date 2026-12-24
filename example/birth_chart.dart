// A sidereal (Lahiri) birth chart with sunrise and the next solar eclipse.
import 'package:astroeph/astroeph.dart';

void main() {
  final eph = Engine.loadBuiltIn();
  const place = Place(
    latitudeDeg: 27.7172,
    longitudeDeg: 85.324,
    heightM: 1400,
  );
  // 4 July 1990, 18:45 on a clock in Nepal (UTC+5:45).
  final birth = Time.local(1990, 7, 4, 18, 45, 0, utcOffsetHours: 5.75);
  final zodiac = Zodiac.sidereal(Ayanamsha.lahiri);

  final houses = eph.houses(place, birth, HouseSystem.placidus, zodiac: zodiac);
  print('Ascendant ${houses.ascendantDeg.toStringAsFixed(4)}');

  const bodies = [
    Body.sun,
    Body.moon,
    Body.mercury,
    Body.venus,
    Body.mars,
    Body.jupiter,
    Body.saturn,
    Body.trueNode,
  ];
  final positions = eph.positions(bodies, birth, place: place, zodiac: zodiac);
  for (final (i, p) in positions.indexed) {
    final house = houses.houseOf(p.longitudeDeg).floor();
    final retrograde = p.isRetrograde ? 'R' : ' ';
    print(
      '${bodies[i].name.padRight(10)} ${p.longitudeDeg.toStringAsFixed(4)} '
      '$retrograde house $house',
    );
  }

  final rise = eph.nextRiseSet(Body.sun, place, birth, RiseSetKind.rise);
  print('Next sunrise ${rise?.time.toDateTime()}');

  final eclipse = eph.solarEclipses(birth, birth.addDays(400)).first;
  print('Next solar eclipse ${eclipse.greatest.time.toDateTime()}');
}
