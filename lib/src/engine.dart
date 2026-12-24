import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart' hide using;

import 'bindings.dart';
import 'native.dart';
import 'options.dart';
import 'time.dart';
import 'types.dart';

T _one<N extends NativeType, T>(
  int Function(Arena a, Pointer<N> out) run,
  T Function(Pointer<N> p) read,
  Pointer<N> Function(Arena a) space,
) => using((a) {
  final out = space(a);
  check(run(a, out));
  return read(out);
});

T? _maybe<N extends NativeType, T>(
  int Function(Arena a, Pointer<N> out) run,
  T Function(Pointer<N> p) read,
  Pointer<N> Function(Arena a) space,
) => using((a) {
  final out = space(a);
  return found(run(a, out)) ? read(out) : null;
});

Never _closed(String what) =>
    throw AstroEphException(ErrorCode.nullPointer, 'this $what is closed');

/// An asteroid or comet followed along its orbit; from [Engine.smallBody].
final class SmallBody implements Finalizable {
  SmallBody._(this._pointer) {
    _finalizer.attach(this, _pointer.cast(), detach: this);
  }

  static final _finalizer = NativeFinalizer(
    Native.addressOf<NativeFunction<Void Function(Pointer<NativeSmallBody>)>>(
      aeph_small_body_close,
    ).cast(),
  );

  Pointer<NativeSmallBody> _pointer;

  Pointer<NativeSmallBody> get _handle =>
      _pointer == nullptr ? _closed('small body') : _pointer;

  /// Frees the memory now instead of at the next garbage collection.
  void close() {
    if (_pointer != nullptr) {
      _finalizer.detach(this);
      aeph_small_body_close(_pointer);
      _pointer = nullptr;
    }
  }
}

/// Loaded ephemeris data and everything calculated from it.
///
/// An engine belongs to the isolate that made it; load another one in each
/// isolate (it takes about a tenth of a millisecond).
final class Engine implements Finalizable {
  Engine._(this._pointer) {
    _finalizer.attach(this, _pointer.cast(), detach: this);
  }

  static final _finalizer = NativeFinalizer(
    Native.addressOf<NativeFunction<Void Function(Pointer<NativeEngine>)>>(
      aeph_close,
    ).cast(),
  );

  Pointer<NativeEngine> _pointer;

  Pointer<NativeEngine> get _handle =>
      _pointer == nullptr ? _closed('engine') : _pointer;

  static Engine _open(
    int Function(Arena a, Pointer<Pointer<NativeEngine>> out) run,
  ) => Engine._(
    using((a) {
      final out = a<Pointer<NativeEngine>>();
      check(run(a, out));
      return out.value;
    }),
  );

  // ---- Data

  /// The data inside this package.
  factory Engine.loadBuiltIn() => _open((_, out) => aeph_load_built_in(out));

  /// A data file on disk: .aeph, or a NASA .bsp file.
  factory Engine.loadFile(String path) => _open(
    (a, out) => aeph_load_file(path.toNativeUtf8(allocator: a).cast(), out),
  );

  /// A data file already in memory, e.g. a Flutter asset.
  factory Engine.loadBytes(Uint8List bytes) =>
      _open((a, out) => aeph_load_bytes(_copy(a, bytes), bytes.length, out));

  static Pointer<Uint8> _copy(Arena a, Uint8List bytes) {
    final p = a<Uint8>(bytes.length + 1);
    p.asTypedList(bytes.length).setAll(0, bytes);
    return p;
  }

  static Pointer<Int32> _codes(Arena a, List<Body> bodies) {
    final codes = a<Int32>(bodies.length + 1);
    for (final (i, b) in bodies.indexed) {
      codes[i] = whole(b.code, ErrorCode.badCode);
    }
    return codes;
  }

  /// Adds another data file; where files overlap, the later one is used.
  void addFile(String path) => using(
    (a) =>
        check(aeph_add_file(_handle, path.toNativeUtf8(allocator: a).cast())),
  );

  /// As [addFile], from memory.
  void addBytes(Uint8List bytes) => using(
    (a) => check(aeph_add_bytes(_handle, _copy(a, bytes), bytes.length)),
  );

  /// Frees the memory now instead of at the next garbage collection.
  void close() {
    if (_pointer != nullptr) {
      _finalizer.detach(this);
      aeph_close(_pointer);
      _pointer = nullptr;
    }
  }

  /// Unpacks the data for the Sun, the Moon and the planets from [start] to
  /// [end] (up to 500 years) ahead of time. Without it the first query there
  /// takes some milliseconds longer. It returns when it is done: about half a
  /// second for a century. To keep a user interface free, run it in another
  /// isolate:
  ///
  /// ```dart
  /// await Isolate.run(() => Engine.loadBuiltIn().prepare(start, end));
  /// ```
  ///
  /// All engines with the built-in data share what is unpacked, also between
  /// isolates; an engine with a data file keeps its own.
  void prepare(Time start, Time end) => using(
    (a) => check(aeph_prepare(_handle, start.toNative(a), end.toNative(a))),
  );

  /// First and last moment for which the data give a body and everything it is
  /// given relative to; null if there is none. Seen from the Earth it needs
  /// data from minutes to hours earlier, as light takes time.
  ({Time start, Time end})? coverage(Body body) => using((a) {
    final (start, end) = (a<NativeTime>(), a<NativeTime>());
    return found(aeph_coverage(_handle, body.code, start, end))
        ? (start: Time.fromNative(start.ref), end: Time.fromNative(end.ref))
        : null;
  });

  /// Delta T (TT - UT1) and its uncertainty.
  DeltaT deltaT(Time time) => _one<NativeDeltaT, DeltaT>(
    (a, out) => aeph_get_delta_t(_handle, time.toNative(a), out),
    (p) => DeltaT.fromNative(p.ref),
    (a) => a<NativeDeltaT>(),
  );

  /// Uses the same Delta T (seconds) at every time; null: the built-in one.
  void setFixedDeltaT(double? seconds) => check(
    seconds == null
        ? aeph_reset_delta_t(_handle)
        : aeph_set_fixed_delta_t(_handle, seconds),
  );

  /// Adjusts historical Delta T to another tidal acceleration of the Moon.
  void setTidalAcceleration(double arcsecPerCentury2) =>
      check(aeph_set_tidal_acceleration(_handle, arcsecPerCentury2));

  // ---- Positions

  /// Where a body is in the zodiac and how it moves, seen from the Earth's
  /// centre or from [place].
  Position position(
    Body body,
    Time time, {
    Place? place,
    Zodiac zodiac = Zodiac.tropical,
  }) => _one<NativePosition, Position>(
    (a, out) => aeph_get_position(
      _handle,
      body.code,
      time.toNative(a),
      place?.toNative(a) ?? nullptr,
      zodiac.toNative(a),
      out,
    ),
    (p) => Position.fromNative(p.ref),
    (a) => a<NativePosition>(),
  );

  /// Several bodies at once, e.g. a whole chart: faster than one by one.
  List<Position> positions(
    List<Body> bodies,
    Time time, {
    Place? place,
    Zodiac zodiac = Zodiac.tropical,
  }) => using((a) {
    final out = a<NativePosition>(bodies.length + 1);
    check(
      aeph_positions(
        _handle,
        _codes(a, bodies),
        bodies.length,
        time.toNative(a),
        place?.toNative(a) ?? nullptr,
        zodiac.toNative(a),
        out,
      ),
    );
    return [
      for (var i = 0; i < bodies.length; i++) Position.fromNative(out[i]),
    ];
  });

  /// Position and velocity in space, seen from another body, or from [place]
  /// on the Earth.
  State observe(
    Body body,
    Time time, {
    Body from = Body.earth,
    Place? place,
    Correction correction = Correction.apparent,
    Frame frame = Frame.trueEclipticOfDate,
  }) => _one<NativeState, State>(
    (a, out) => place == null
        ? aeph_observe(
            _handle,
            body.code,
            from.code,
            time.toNative(a),
            correction.code,
            frame.code,
            out,
          )
        : aeph_observe_at(
            _handle,
            body.code,
            place.toNative(a),
            time.toNative(a),
            correction.code,
            frame.code,
            out,
          ),
    (p) => State.fromNative(p.ref),
    (a) => a<NativeState>(),
  );

  /// Longitude seen from the Sun, degrees.
  double heliocentricLongitude(
    Body body,
    Time time, {
    Zodiac zodiac = Zodiac.tropical,
  }) => readNumber(
    (a, out) => aeph_heliocentric_longitude(
      _handle,
      body.code,
      time.toNative(a),
      zodiac.toNative(a),
      out,
    ),
  );

  /// Phase, brightness and size of the Moon or a planet.
  Appearance appearance(Body body, Time time) =>
      _one<NativeAppearance, Appearance>(
        (a, out) =>
            aeph_get_appearance(_handle, body.code, time.toNative(a), out),
        (p) => Appearance.fromNative(p.ref),
        (a) => a<NativeAppearance>(),
      );

  /// The constellation a body is in; a [place] matters only for the Moon.
  Constellation constellation(Body body, Time time, {Place? place}) =>
      _one<NativeConstellation, Constellation>(
        (a, out) => aeph_get_constellation(
          _handle,
          body.code,
          time.toNative(a),
          place?.toNative(a) ?? nullptr,
          out,
        ),
        (p) => Constellation.fromNative(p.ref),
        (a) => a<NativeConstellation>(),
      );

  /// The orbit of a body at this moment.
  Orbit orbit(Body body, Time time, {Frame frame = Frame.eclipticJ2000}) =>
      _one<NativeOrbit, Orbit>(
        (a, out) => aeph_get_orbit(
          _handle,
          body.code,
          time.toNative(a),
          frame.code,
          out,
        ),
        (p) => Orbit.fromNative(p.ref),
        (a) => a<NativeOrbit>(),
      );

  /// Altitude and azimuth of a body or star.
  Horizontal altitudeAzimuth(Target what, Place place, Time time) =>
      _one<NativeHorizontal, Horizontal>(
        (a, out) => aeph_altitude_azimuth(
          _handle,
          what.bodyCode,
          what.starToNative(a),
          place.toNative(a),
          time.toNative(a),
          out,
        ),
        (p) => Horizontal.fromNative(p.ref),
        (a) => a<NativeHorizontal>(),
      );

  /// Apparent place of a star.
  Position starPosition(
    Star star,
    Time time, {
    Place? place,
    Zodiac zodiac = Zodiac.tropical,
  }) => _one<NativePosition, Position>(
    (a, out) => aeph_star_position(
      _handle,
      Target.star(star).starToNative(a),
      time.toNative(a),
      place?.toNative(a) ?? nullptr,
      zodiac.toNative(a),
      out,
    ),
    (p) => Position.fromNative(p.ref),
    (a) => a<NativePosition>(),
  );

  /// Follows an asteroid or comet from its published orbit, for use between
  /// [start] and [end].
  SmallBody smallBody(Elements elements, Time start, Time end) => SmallBody._(
    using((a) {
      final out = a<Pointer<NativeSmallBody>>();
      check(
        aeph_small_body_open(
          _handle,
          elements.toNative(a),
          start.toNative(a),
          end.toNative(a),
          out,
        ),
      );
      return out.value;
    }),
  );

  /// Apparent position of an asteroid or comet.
  Position smallBodyPosition(
    SmallBody body,
    Time time, {
    Place? place,
    Zodiac zodiac = Zodiac.tropical,
  }) => _one<NativePosition, Position>(
    (a, out) => aeph_small_body_position(
      _handle,
      body._handle,
      time.toNative(a),
      place?.toNative(a) ?? nullptr,
      zodiac.toNative(a),
      out,
    ),
    (p) => Position.fromNative(p.ref),
    (a) => a<NativePosition>(),
  );

  // ---- Houses and local time

  /// House cusps and angles. Some systems do not exist near the poles.
  Houses houses(
    Place place,
    Time time,
    HouseSystem system, {
    Zodiac zodiac = Zodiac.tropical,
  }) => _one<NativeHouses, Houses>(
    (a, out) => aeph_get_houses(
      _handle,
      place.toNative(a),
      time.toNative(a),
      system.code,
      zodiac.toNative(a),
      out,
    ),
    (p) => Houses.fromNative(p.ref),
    (a) => a<NativeHouses>(),
  );

  /// How fast the cusps and angles move.
  HouseSpeeds houseSpeeds(
    Place place,
    Time time,
    HouseSystem system, {
    Zodiac zodiac = Zodiac.tropical,
  }) => _one<NativeHouseSpeeds, HouseSpeeds>(
    (a, out) => aeph_get_house_speeds(
      _handle,
      place.toNative(a),
      time.toNative(a),
      system.code,
      zodiac.toNative(a),
      out,
    ),
    (p) => HouseSpeeds.fromNative(p.ref),
    (a) => a<NativeHouseSpeeds>(),
  );

  /// House of a body from its true place in the sky: 4.5 is the middle of
  /// house 4.
  double housePosition(Body body, Place place, Time time, HouseSystem system) =>
      readNumber(
        (a, out) => aeph_house_position(
          _handle,
          body.code,
          place.toNative(a),
          time.toNative(a),
          system.code,
          out,
        ),
      );

  /// Gauquelin sector of a body, from 1 to below 37.
  double gauquelinSector(Body body, Place place, Time time) => readNumber(
    (a, out) => aeph_gauquelin_sector(
      _handle,
      body.code,
      place.toNative(a),
      time.toNative(a),
      out,
    ),
  );

  /// Local apparent sidereal time, degrees.
  double siderealTime(Time time, double longitudeDeg) => readNumber(
    (a, out) =>
        aeph_sidereal_time(_handle, time.toNative(a), longitudeDeg, out),
  );

  /// Sundial time minus mean solar time, seconds.
  double equationOfTime(Time time) => readNumber(
    (a, out) => aeph_equation_of_time(_handle, time.toNative(a), out),
  );

  // ---- Events

  /// Times when a body enters a new sign (or another equal division).
  List<Ingress> ingresses(
    Body body,
    Time start,
    Time end, {
    double divisionDeg = 30,
    Zodiac zodiac = Zodiac.tropical,
  }) => readList<NativeIngress, Ingress>(
    (a, out, count) => aeph_ingresses(
      _handle,
      body.code,
      divisionDeg,
      start.toNative(a),
      end.toNative(a),
      zodiac.toNative(a),
      out,
      count,
    ),
    (list, i) => Ingress.fromNative(list[i]),
  );

  /// Times when a body is at a longitude, e.g. returns to its birth place.
  List<EventTime> longitudeCrossings(
    Body body,
    double longitudeDeg,
    Time start,
    Time end, {
    Zodiac zodiac = Zodiac.tropical,
  }) => readList<NativeEventTime, EventTime>(
    (a, out, count) => aeph_longitude_crossings(
      _handle,
      body.code,
      longitudeDeg,
      start.toNative(a),
      end.toNative(a),
      zodiac.toNative(a),
      out,
      count,
    ),
    (list, i) => EventTime.fromNative(list[i]),
  );

  /// The same for longitudes seen from the Sun.
  List<EventTime> heliocentricCrossings(
    Body body,
    double longitudeDeg,
    Time start,
    Time end, {
    Zodiac zodiac = Zodiac.tropical,
  }) => readList<NativeEventTime, EventTime>(
    (a, out, count) => aeph_heliocentric_crossings(
      _handle,
      body.code,
      longitudeDeg,
      start.toNative(a),
      end.toNative(a),
      zodiac.toNative(a),
      out,
      count,
    ),
    (list, i) => EventTime.fromNative(list[i]),
  );

  /// Times when [first] is exactly [angleDeg] ahead of [second]. For an aspect
  /// on either side, also search 360 minus the angle; for several bodies or
  /// angles [allAspects] is much faster.
  List<EventTime> aspects(
    Body first,
    Body second,
    double angleDeg,
    Time start,
    Time end,
  ) => readList<NativeEventTime, EventTime>(
    (a, out, count) => aeph_aspects(
      _handle,
      first.code,
      second.code,
      angleDeg,
      start.toNative(a),
      end.toNative(a),
      out,
      count,
    ),
    (list, i) => EventTime.fromNative(list[i]),
  );

  /// Every aspect between any two of [bodies], in time order: when their
  /// longitudes are one of [anglesDeg] (0 to 180) apart, whichever is ahead.
  List<Aspect> allAspects(
    List<Body> bodies,
    List<double> anglesDeg,
    Time start,
    Time end,
  ) => readList<NativeAspect, Aspect>((a, out, count) {
    final angles = a<Double>(anglesDeg.length + 1);
    angles.asTypedList(anglesDeg.length).setAll(0, anglesDeg);
    return aeph_all_aspects(
      _handle,
      _codes(a, bodies),
      bodies.length,
      angles,
      anglesDeg.length,
      start.toNative(a),
      end.toNative(a),
      out,
      count,
    );
  }, (list, i) => Aspect.fromNative(list[i]));

  /// New, quarter and full Moons.
  List<MoonPhase> moonPhases(Time start, Time end) =>
      readList<NativeMoonPhase, MoonPhase>(
        (a, out, count) => aeph_moon_phases(
          _handle,
          start.toNative(a),
          end.toNative(a),
          out,
          count,
        ),
        (list, i) => MoonPhase.fromNative(list[i]),
      );

  /// Equinoxes and solstices.
  List<Season> seasons(Time start, Time end) => readList<NativeSeason, Season>(
    (a, out, count) =>
        aeph_seasons(_handle, start.toNative(a), end.toNative(a), out, count),
    (list, i) => Season.fromNative(list[i]),
  );

  /// Times when a planet turns retrograde or direct.
  List<Station> stations(
    Body body,
    Time start,
    Time end, {
    Zodiac zodiac = Zodiac.tropical,
  }) => readList<NativeStation, Station>(
    (a, out, count) => aeph_stations(
      _handle,
      body.code,
      start.toNative(a),
      end.toNative(a),
      zodiac.toNative(a),
      out,
      count,
    ),
    (list, i) => Station.fromNative(list[i]),
  );

  /// Closest and farthest points, e.g. the Moon from the Earth.
  List<DistanceExtreme> closestAndFarthest(
    Body body,
    Body center,
    Time start,
    Time end,
  ) => readList<NativeDistanceExtreme, DistanceExtreme>(
    (a, out, count) => aeph_closest_and_farthest(
      _handle,
      body.code,
      center.code,
      start.toNative(a),
      end.toNative(a),
      out,
      count,
    ),
    (list, i) => DistanceExtreme.fromNative(list[i]),
  );

  /// Times when a body crosses the ecliptic.
  List<LatitudeEvent> nodeCrossings(Body body, Time start, Time end) =>
      readList<NativeLatitudeEvent, LatitudeEvent>(
        (a, out, count) => aeph_node_crossings(
          _handle,
          body.code,
          start.toNative(a),
          end.toNative(a),
          out,
          count,
        ),
        (list, i) => LatitudeEvent.fromNative(list[i]),
      );

  /// Greatest northern and southern latitudes of a body.
  List<LatitudeEvent> latitudeExtremes(Body body, Time start, Time end) =>
      readList<NativeLatitudeEvent, LatitudeEvent>(
        (a, out, count) => aeph_latitude_extremes(
          _handle,
          body.code,
          start.toNative(a),
          end.toNative(a),
          out,
          count,
        ),
        (list, i) => LatitudeEvent.fromNative(list[i]),
      );

  // ---- Rising and setting

  /// The next rising, setting or transit; null if there is none.
  RiseSetEvent? nextRiseSet(
    Body body,
    Place place,
    Time after,
    RiseSetKind kind, {
    RiseSetOptions options = const RiseSetOptions(),
  }) => _maybe<NativeRiseSetEvent, RiseSetEvent>(
    (a, out) => aeph_next_rise_set(
      _handle,
      body.code,
      place.toNative(a),
      after.toNative(a),
      kind.code,
      options.toNative(a),
      out,
    ),
    (p) => RiseSetEvent.fromNative(p.ref),
    (a) => a<NativeRiseSetEvent>(),
  );

  /// All risings, settings and transits of a body or star in a period.
  List<RiseSetEvent> riseSet(
    Target what,
    Place place,
    Time start,
    Time end, {
    RiseSetOptions options = const RiseSetOptions(),
  }) => readList<NativeRiseSetEvent, RiseSetEvent>(
    (a, out, count) => aeph_rise_set(
      _handle,
      what.bodyCode,
      what.starToNative(a),
      place.toNative(a),
      start.toNative(a),
      end.toNative(a),
      options.toNative(a),
      out,
      count,
    ),
    (list, i) => RiseSetEvent.fromNative(list[i]),
  );

  // ---- Eclipses, occultations and transits

  /// Solar eclipses anywhere on Earth.
  List<SolarEclipse> solarEclipses(Time start, Time end) =>
      readList<NativeSolarEclipse, SolarEclipse>(
        (a, out, count) => aeph_solar_eclipses(
          _handle,
          start.toNative(a),
          end.toNative(a),
          out,
          count,
        ),
        (list, i) => SolarEclipse.fromNative(list[i]),
      );

  /// Solar eclipses with their maximum at the place between [start] and [end];
  /// the Sun may be below the horizon.
  List<LocalSolarEclipse> solarEclipsesAt(Place place, Time start, Time end) =>
      readList<NativeLocalSolarEclipse, LocalSolarEclipse>(
        (a, out, count) => aeph_solar_eclipses_at(
          _handle,
          place.toNative(a),
          start.toNative(a),
          end.toNative(a),
          out,
          count,
        ),
        (list, i) => LocalSolarEclipse.fromNative(list[i]),
      );

  /// How much of the Sun is covered at a place and moment.
  SolarEclipseView solarEclipseView(Place place, Time time) =>
      _one<NativeSolarEclipseView, SolarEclipseView>(
        (a, out) => aeph_get_solar_eclipse_view(
          _handle,
          place.toNative(a),
          time.toNative(a),
          out,
        ),
        (p) => SolarEclipseView.fromNative(p.ref),
        (a) => a<NativeSolarEclipseView>(),
      );

  /// Where the middle of the Moon's shadow is; null if it misses the Earth.
  CentralPoint? solarEclipseCenter(Time time) =>
      _maybe<NativeCentralPoint, CentralPoint>(
        (a, out) => aeph_solar_eclipse_center(_handle, time.toNative(a), out),
        (p) => CentralPoint.fromNative(p.ref),
        (a) => a<NativeCentralPoint>(),
      );

  /// The edges of the path of totality (or of the annular eclipse) at a moment; null outside.
  PathLimits? solarEclipseLimits(Time time) =>
      _maybe<NativePathLimits, PathLimits>(
        (a, out) => aeph_solar_eclipse_limits(_handle, time.toNative(a), out),
        (p) => PathLimits.fromNative(p.ref),
        (a) => a<NativePathLimits>(),
      );

  /// Lunar eclipses.
  List<LunarEclipse> lunarEclipses(
    Time start,
    Time end, {
    ShadowRule shadow = ShadowRule.danjon,
  }) => readList<NativeLunarEclipse, LunarEclipse>(
    (a, out, count) => aeph_lunar_eclipses(
      _handle,
      start.toNative(a),
      end.toNative(a),
      shadow.code,
      out,
      count,
    ),
    (list, i) => LunarEclipse.fromNative(list[i]),
  );

  /// Lunar eclipses with what a place sees; check isVisible.
  List<LocalLunarEclipse> lunarEclipsesAt(
    Place place,
    Time start,
    Time end, {
    ShadowRule shadow = ShadowRule.danjon,
  }) => readList<NativeLocalLunarEclipse, LocalLunarEclipse>(
    (a, out, count) => aeph_lunar_eclipses_at(
      _handle,
      place.toNative(a),
      start.toNative(a),
      end.toNative(a),
      shadow.code,
      out,
      count,
    ),
    (list, i) => LocalLunarEclipse.fromNative(list[i]),
  );

  /// How deep the Moon is in the Earth's shadow at a moment.
  LunarEclipseView lunarEclipseView(
    Time time, {
    ShadowRule shadow = ShadowRule.danjon,
  }) => _one<NativeLunarEclipseView, LunarEclipseView>(
    (a, out) => aeph_get_lunar_eclipse_view(
      _handle,
      time.toNative(a),
      shadow.code,
      out,
    ),
    (p) => LunarEclipseView.fromNative(p.ref),
    (a) => a<NativeLunarEclipseView>(),
  );

  /// Times when the Moon covers a planet or star somewhere on Earth.
  List<Occultation> occultations(Target what, Time start, Time end) =>
      readList<NativeOccultation, Occultation>(
        (a, out, count) => aeph_occultations(
          _handle,
          what.bodyCode,
          what.starToNative(a),
          start.toNative(a),
          end.toNative(a),
          out,
          count,
        ),
        (list, i) => Occultation.fromNative(list[i]),
      );

  /// Times when the Moon covers a planet or star at a place.
  List<LocalOccultation> occultationsAt(
    Target what,
    Place place,
    Time start,
    Time end,
  ) => readList<NativeLocalOccultation, LocalOccultation>(
    (a, out, count) => aeph_occultations_at(
      _handle,
      what.bodyCode,
      what.starToNative(a),
      place.toNative(a),
      start.toNative(a),
      end.toNative(a),
      out,
      count,
    ),
    (list, i) => LocalOccultation.fromNative(list[i]),
  );

  /// Transits of Mercury or Venus across the Sun, seen from the Earth's centre.
  List<Transit> transits(Body planet, Time start, Time end) =>
      readList<NativeTransit, Transit>(
        (a, out, count) => aeph_transits(
          _handle,
          planet.code,
          start.toNative(a),
          end.toNative(a),
          out,
          count,
        ),
        (list, i) => Transit.fromNative(list[i]),
      );

  /// Transits of Mercury or Venus across the Sun, seen from a place.
  List<LocalTransit> transitsAt(
    Body planet,
    Place place,
    Time start,
    Time end,
  ) => readList<NativeLocalTransit, LocalTransit>(
    (a, out, count) => aeph_transits_at(
      _handle,
      planet.code,
      place.toNative(a),
      start.toNative(a),
      end.toNative(a),
      out,
      count,
    ),
    (list, i) => LocalTransit.fromNative(list[i]),
  );

  // ---- First and last visibility

  /// First and last visibility of a planet or star. [arcusVisionisDeg] is how
  /// far below the horizon the Sun must be; Mercury to Saturn have a default.
  List<HeliacalEvent> heliacalEvents(
    Target what,
    Place place,
    Time start,
    Time end, {
    double arcusVisionisDeg = 0,
  }) => readList<NativeHeliacalEvent, HeliacalEvent>(
    (a, out, count) => aeph_heliacal_events(
      _handle,
      what.bodyCode,
      what.starToNative(a),
      place.toNative(a),
      start.toNative(a),
      end.toNative(a),
      arcusVisionisDeg,
      out,
      count,
    ),
    (list, i) => HeliacalEvent.fromNative(list[i]),
  );

  /// Can the thin Moon be seen at the next sunset? Yallop's method.
  Crescent? crescent(
    Place place,
    Time start, {
    CrescentSession session = CrescentSession.evening,
  }) => _maybe<NativeCrescent, Crescent>(
    (a, out) => aeph_get_crescent(
      _handle,
      place.toNative(a),
      start.toNative(a),
      session.code,
      out,
    ),
    (p) => Crescent.fromNative(p.ref),
    (a) => a<NativeCrescent>(),
  );

  /// The same by Odeh's method.
  CrescentOdeh? crescentOdeh(
    Place place,
    Time start, {
    CrescentSession session = CrescentSession.evening,
  }) => _maybe<NativeCrescentOdeh, CrescentOdeh>(
    (a, out) => aeph_get_crescent_odeh(
      _handle,
      place.toNative(a),
      start.toNative(a),
      session.code,
      out,
    ),
    (p) => CrescentOdeh.fromNative(p.ref),
    (a) => a<NativeCrescentOdeh>(),
  );
}

// ---- Things that need no data

/// Longitudes in houses.
extension HouseOf on Houses {
  /// The house a longitude is in: 4.5 is the middle of house 4.
  double houseOf(double longitudeDeg) => readNumber((a, out) {
    final p = a<NativeHouses>();
    for (final (i, c) in cuspsDeg.indexed) {
      p.ref.cuspsDeg[i] = c;
    }
    p.ref
      ..ascendantDeg = ascendantDeg
      ..mcDeg = mcDeg
      ..armcDeg = armcDeg
      ..vertexDeg = vertexDeg
      ..eastPointDeg = eastPointDeg
      ..obliquityDeg = obliquityDeg;
    return aeph_house_of(p, longitudeDeg, out);
  });
}

extension ZodiacValue on Zodiac {
  /// The ayanamsha at a moment (0 for the tropical zodiac).
  AyanamshaValue ayanamsha(Time time) =>
      _one<NativeAyanamshaValue, AyanamshaValue>(
        (a, out) => aeph_get_ayanamsha(toNative(a), time.toNative(a), out),
        (p) => AyanamshaValue.fromNative(p.ref),
        (a) => a<NativeAyanamshaValue>(),
      );
}

/// A built-in star by name, "alpha Vir", "61 Cyg" or "HD 116658"; null if unknown.
NamedStar? findStar(String name) => _maybe<NativeNamedStar, NamedStar>(
  (a, out) => aeph_find_star(name.toNativeUtf8(allocator: a).cast(), out),
  (p) => NamedStar.fromNative(p.ref),
  (a) => a<NativeNamedStar>(),
);

/// The constellation at a right ascension and declination of J2000 (ICRS).
Constellation findConstellation(
  double rightAscensionDeg,
  double declinationDeg,
) => _one<NativeConstellation, Constellation>(
  (a, out) => aeph_find_constellation(rightAscensionDeg, declinationDeg, out),
  (p) => Constellation.fromNative(p.ref),
  (a) => a<NativeConstellation>(),
);

/// All built-in stars.
List<NamedStar> namedStars() => [
  for (var i = 0; i < aeph_star_count(); i++)
    _one<NativeNamedStar, NamedStar>(
      (a, out) => aeph_star_at(i, out),
      (p) => NamedStar.fromNative(p.ref),
      (a) => a<NativeNamedStar>(),
    ),
];

int _code(
  String name,
  int Function(Pointer<Char> name, Pointer<Int32> out) run,
) => using((a) {
  final out = a<Int32>();
  check(run(name.toNativeUtf8(allocator: a).cast(), out));
  return out.value;
});

extension BodyName on Body {
  /// English name.
  String get name => readText((b, n) => aeph_body_name(code, b, n));
}

extension HouseSystemName on HouseSystem {
  /// English name.
  String get name => readText((b, n) => aeph_house_system_name(code, b, n));
}

extension AyanamshaName on Ayanamsha {
  /// English name.
  String get name => readText((b, n) => aeph_ayanamsha_name(code, b, n));
}

/// The body with this English name.
Body bodyFromName(String name) => Body(_code(name, aeph_body_from_name));

/// The house system with this English name.
HouseSystem houseSystemFromName(String name) =>
    HouseSystem(_code(name, aeph_house_system_from_name));

/// The ayanamsha with this English name.
Ayanamsha ayanamshaFromName(String name) =>
    Ayanamsha(_code(name, aeph_ayanamsha_from_name));

/// Version of the calculation library.
String libraryVersion() => readText(aeph_version);
