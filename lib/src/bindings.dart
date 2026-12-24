// Written by tools/generate.py of astroeph-c: do not edit.
// ignore_for_file: non_constant_identifier_names

@DefaultAsset('package:astroeph/src/bindings.dart')
library;

import 'dart:ffi';

import 'native.dart';
import 'types.dart';

/// The number that aeph_interface() of the matching compiled library returns.
const interfaceNumber = 1838789185;

final class NativeEngine extends Opaque {}

final class NativeSmallBody extends Opaque {}

final class NativeTime extends Struct {
  @Double()
  external double jd1;
  @Double()
  external double jd2;
}

final class NativeDateTime extends Struct {
  @Double()
  external double second;
  @Int32()
  external int year;
  @Int32()
  external int month;
  @Int32()
  external int day;
  @Int32()
  external int hour;
  @Int32()
  external int minute;
  @Int32()
  external int reserved;
}

final class NativeDeltaT extends Struct {
  @Double()
  external double seconds;
  @Double()
  external double uncertaintyS;
  @Int32()
  external int source;
  @Int32()
  external int reserved;
}

final class NativePlace extends Struct {
  @Double()
  external double latitudeDeg;
  @Double()
  external double longitudeDeg;
  @Double()
  external double heightM;
}

final class NativeStar extends Struct {
  @Double()
  external double raDeg;
  @Double()
  external double decDeg;
  @Double()
  external double epochJd;
  @Double()
  external double pmRaMasYr;
  @Double()
  external double pmDecMasYr;
  @Double()
  external double parallaxMas;
  @Double()
  external double radialVelocityKmS;
}

final class NativeNamedStar extends Struct {
  external NativeStar star;
  @Double()
  external double magnitude;
  @Int32()
  external int catalogue;
  @Int32()
  external int reserved;
  @Array(32)
  external Array<Uint8> name;
  @Array(16)
  external Array<Uint8> bayer;
}

final class NativeConstellation extends Struct {
  @Array(24)
  external Array<Uint8> name;
  @Array(8)
  external Array<Uint8> abbreviation;
}

final class NativeZodiac extends Struct {
  @Int32()
  external int kind;
  @Int32()
  external int reserved;
  @Double()
  external double epoch;
  @Double()
  external double value;
  external NativeStar star;
}

final class NativePosition extends Struct {
  @Double()
  external double longitudeDeg;
  @Double()
  external double latitudeDeg;
  @Double()
  external double distanceAu;
  @Double()
  external double longitudeSpeedDegDay;
  @Double()
  external double latitudeSpeedDegDay;
  @Double()
  external double distanceSpeedAuDay;
  @Double()
  external double rightAscensionDeg;
  @Double()
  external double declinationDeg;
  @Double()
  external double rightAscensionSpeedDegDay;
  @Double()
  external double declinationSpeedDegDay;
  @Int32()
  external int isRetrograde;
  @Int32()
  external int reserved;
}

final class NativeHouses extends Struct {
  @Array(12)
  external Array<Double> cuspsDeg;
  @Double()
  external double ascendantDeg;
  @Double()
  external double mcDeg;
  @Double()
  external double armcDeg;
  @Double()
  external double vertexDeg;
  @Double()
  external double eastPointDeg;
  @Double()
  external double obliquityDeg;
}

final class NativeHouseSpeeds extends Struct {
  @Array(12)
  external Array<Double> cuspsDegDay;
  @Double()
  external double ascendantDegDay;
  @Double()
  external double mcDegDay;
  @Double()
  external double armcDegDay;
  @Double()
  external double vertexDegDay;
  @Double()
  external double eastPointDegDay;
}

final class NativeAyanamshaValue extends Struct {
  @Double()
  external double meanDeg;
  @Double()
  external double trueDeg;
}

final class NativeState extends Struct {
  @Array(3)
  external Array<Double> positionKm;
  @Array(3)
  external Array<Double> velocityKmS;
  @Double()
  external double longitudeDeg;
  @Double()
  external double latitudeDeg;
  @Double()
  external double distanceAu;
}

final class NativeHorizontal extends Struct {
  @Double()
  external double altitudeDeg;
  @Double()
  external double azimuthDeg;
  @Double()
  external double hourAngleDeg;
  @Double()
  external double distanceKm;
}

final class NativeAppearance extends Struct {
  @Double()
  external double phaseAngleDeg;
  @Double()
  external double illuminatedFraction;
  @Double()
  external double elongationDeg;
  @Double()
  external double sunDistanceAu;
  @Double()
  external double earthDistanceAu;
  @Double()
  external double magnitude;
  @Double()
  external double saturnGlobeMagnitude;
  @Double()
  external double angularDiameterArcsec;
}

final class NativeEventTime extends Struct {
  external NativeTime time;
  @Double()
  external double utUncertaintyS;
}

final class NativeIngress extends Struct {
  external NativeEventTime at;
  @Int32()
  external int division;
  @Int32()
  external int isDirect;
}

final class NativeStation extends Struct {
  external NativeEventTime at;
  @Double()
  external double longitudeDeg;
  @Int32()
  external int isTurningRetrograde;
  @Int32()
  external int reserved;
}

final class NativeAspect extends Struct {
  external NativeEventTime at;
  @Int32()
  external int first;
  @Int32()
  external int second;
  @Double()
  external double angleDeg;
}

final class NativeMoonPhase extends Struct {
  external NativeEventTime at;
  @Int32()
  external int phase;
  @Int32()
  external int reserved;
}

final class NativeSeason extends Struct {
  external NativeEventTime at;
  @Int32()
  external int season;
  @Int32()
  external int reserved;
}

final class NativeDistanceExtreme extends Struct {
  external NativeEventTime at;
  @Double()
  external double distanceKm;
  @Int32()
  external int isFarthest;
  @Int32()
  external int reserved;
}

final class NativeLatitudeEvent extends Struct {
  external NativeEventTime at;
  @Double()
  external double longitudeDeg;
  @Double()
  external double latitudeDeg;
  @Int32()
  external int isNorth;
  @Int32()
  external int reserved;
}

final class NativeRiseSetOptions extends Struct {
  @Int32()
  external int refraction;
  @Int32()
  external int limb;
  @Double()
  external double horizonAltitudeDeg;
  @Double()
  external double pressureHpa;
  @Double()
  external double temperatureC;
}

final class NativeRiseSetEvent extends Struct {
  external NativeTime time;
  external NativeHorizontal horizontal;
  @Int32()
  external int kind;
  @Int32()
  external int reserved;
}

final class NativeEclipsePhase extends Struct {
  external NativeEventTime begin;
  external NativeEventTime end;
}

final class NativeSolarEclipse extends Struct {
  external NativeEventTime greatest;
  external NativeEclipsePhase partial;
  external NativeEclipsePhase centralLine;
  @Double()
  external double gamma;
  @Double()
  external double magnitude;
  @Int32()
  external int kind;
  @Int32()
  external int saros;
  @Int32()
  external int isCentral;
  @Int32()
  external int hasCentralLine;
}

final class NativeLocalSolarEclipse extends Struct {
  external NativeEventTime maximum;
  external NativeEclipsePhase partial;
  external NativeEclipsePhase central;
  @Double()
  external double magnitude;
  @Double()
  external double obscuration;
  @Double()
  external double sunAltitudeDeg;
  @Int32()
  external int kind;
  @Int32()
  external int saros;
  @Int32()
  external int hasCentral;
  @Int32()
  external int reserved;
}

final class NativeSolarEclipseView extends Struct {
  @Double()
  external double magnitude;
  @Double()
  external double obscuration;
  @Double()
  external double diameterRatio;
  @Double()
  external double separationDeg;
  @Double()
  external double sunAltitudeDeg;
  @Double()
  external double sunAzimuthDeg;
  @Int32()
  external int kind;
  @Int32()
  external int reserved;
}

final class NativeCentralPoint extends Struct {
  @Double()
  external double latitudeDeg;
  @Double()
  external double longitudeDeg;
  @Double()
  external double sunAltitudeDeg;
  @Double()
  external double pathWidthKm;
  @Int32()
  external int isTotal;
  @Int32()
  external int reserved;
}

final class NativePathLimit extends Struct {
  @Double()
  external double latitudeDeg;
  @Double()
  external double longitudeDeg;
  @Double()
  external double sunAltitudeDeg;
}

final class NativePathLimits extends Struct {
  external NativePathLimit north;
  external NativePathLimit south;
  @Int32()
  external int hasNorth;
  @Int32()
  external int hasSouth;
  @Int32()
  external int isTotal;
  @Int32()
  external int reserved;
}

final class NativeLunarEclipse extends Struct {
  external NativeEventTime greatest;
  external NativeEclipsePhase penumbral;
  external NativeEclipsePhase partial;
  external NativeEclipsePhase total;
  @Double()
  external double umbralMagnitude;
  @Double()
  external double penumbralMagnitude;
  @Int32()
  external int kind;
  @Int32()
  external int saros;
  @Int32()
  external int hasPartial;
  @Int32()
  external int hasTotal;
}

final class NativeLocalLunarEclipse extends Struct {
  external NativeLunarEclipse eclipse;
  @Double()
  external double moonAltitudeDeg;
  external NativeTime moonrise;
  external NativeTime moonset;
  @Int32()
  external int isVisible;
  @Int32()
  external int hasMoonrise;
  @Int32()
  external int hasMoonset;
  @Int32()
  external int reserved;
}

final class NativeLunarEclipseView extends Struct {
  @Double()
  external double umbralMagnitude;
  @Double()
  external double penumbralMagnitude;
  @Double()
  external double separationDeg;
  @Int32()
  external int kind;
  @Int32()
  external int reserved;
}

final class NativeOccultation extends Struct {
  external NativeEventTime greatest;
  @Double()
  external double gamma;
}

final class NativeTransit extends Struct {
  external NativeEventTime greatest;
  external NativeEclipsePhase exterior;
  external NativeEclipsePhase interior;
  @Double()
  external double separationArcsec;
  @Double()
  external double separationSunRadii;
  @Int32()
  external int hasInterior;
  @Int32()
  external int reserved;
}

final class NativeLocalTransit extends Struct {
  external NativeTransit transit;
  @Double()
  external double sunAltitudeBeginDeg;
  @Double()
  external double sunAltitudeDeg;
  @Double()
  external double sunAltitudeEndDeg;
  @Int32()
  external int isVisible;
  @Int32()
  external int reserved;
}

final class NativeLocalOccultation extends Struct {
  external NativeEventTime maximum;
  external NativeEventTime disappearance;
  external NativeEventTime reappearance;
  @Double()
  external double minSeparationMoonRadii;
  @Double()
  external double moonAltitudeDeg;
  @Double()
  external double sunAltitudeDeg;
  @Int32()
  external int isCentral;
  @Int32()
  external int hasDisappearance;
  @Int32()
  external int hasReappearance;
  @Int32()
  external int reserved;
}

final class NativeHeliacalEvent extends Struct {
  external NativeEventTime at;
  @Double()
  external double sunAltitudeDeg;
  @Int32()
  external int kind;
  @Int32()
  external int reserved;
}

final class NativeCrescent extends Struct {
  external NativeTime sunEvent;
  external NativeTime moonEvent;
  external NativeTime bestTime;
  @Double()
  external double lagMinutes;
  @Double()
  external double arclDeg;
  @Double()
  external double arcvDeg;
  @Double()
  external double dazDeg;
  @Double()
  external double widthArcmin;
  @Double()
  external double q;
  @Int32()
  external int category;
  @Int32()
  external int reserved;
}

final class NativeCrescentOdeh extends Struct {
  external NativeTime time;
  @Double()
  external double arcvDeg;
  @Double()
  external double dazDeg;
  @Double()
  external double arclDeg;
  @Double()
  external double widthArcmin;
  @Double()
  external double v;
  @Int32()
  external int zone;
  @Int32()
  external int reserved;
}

final class NativeOrbit extends Struct {
  @Double()
  external double semiMajorAxisAu;
  @Double()
  external double eccentricity;
  @Double()
  external double inclinationDeg;
  @Double()
  external double nodeDeg;
  @Double()
  external double argPerihelionDeg;
  @Double()
  external double perihelionLongitudeDeg;
  @Double()
  external double meanAnomalyDeg;
  @Double()
  external double trueAnomalyDeg;
  @Double()
  external double meanLongitudeDeg;
  @Double()
  external double meanMotionDegDay;
  @Double()
  external double periodDays;
  @Double()
  external double perihelionDistanceAu;
  @Double()
  external double aphelionDistanceAu;
  @Double()
  external double perihelionTimeJdTdb;
}

final class NativeElements extends Struct {
  @Double()
  external double epochJd;
  @Double()
  external double qAu;
  @Double()
  external double eccentricity;
  @Double()
  external double iDeg;
  @Double()
  external double nodeDeg;
  @Double()
  external double periDeg;
  @Double()
  external double tpJd;
}

@Native<Pointer<Void> Function(Size)>()
external Pointer<Void> aeph_alloc(int size);

@Native<Void Function(Pointer<Void>)>()
external void aeph_free(Pointer<Void> memory);

@Native<Int32 Function(Pointer<Char>, Size)>()
external int aeph_last_error(Pointer<Char> buffer, int capacity);

@Native<Int32 Function(Pointer<Char>, Size)>()
external int aeph_version(Pointer<Char> buffer, int capacity);

@Native<Int32 Function()>()
external int aeph_interface();

@Native<Int32 Function(Pointer<Pointer<NativeEngine>>)>()
external int aeph_load_built_in(Pointer<Pointer<NativeEngine>> out);

@Native<Int32 Function(Pointer<Char>, Pointer<Pointer<NativeEngine>>)>()
external int aeph_load_file(
  Pointer<Char> path,
  Pointer<Pointer<NativeEngine>> out,
);

@Native<Int32 Function(Pointer<Uint8>, Size, Pointer<Pointer<NativeEngine>>)>()
external int aeph_load_bytes(
  Pointer<Uint8> bytes,
  int count,
  Pointer<Pointer<NativeEngine>> out,
);

@Native<Int32 Function(Pointer<NativeEngine>, Pointer<Char>)>()
external int aeph_add_file(Pointer<NativeEngine> engine, Pointer<Char> path);

@Native<Int32 Function(Pointer<NativeEngine>, Pointer<Uint8>, Size)>()
external int aeph_add_bytes(
  Pointer<NativeEngine> engine,
  Pointer<Uint8> bytes,
  int count,
);

@Native<Void Function(Pointer<NativeEngine>)>()
external void aeph_close(Pointer<NativeEngine> engine);

@Native<Int32 Function(Pointer<NativeEngine>, Double)>()
external int aeph_set_fixed_delta_t(
  Pointer<NativeEngine> engine,
  double seconds,
);

@Native<Int32 Function(Pointer<NativeEngine>, Double)>()
external int aeph_set_tidal_acceleration(
  Pointer<NativeEngine> engine,
  double acceleration,
);

@Native<Int32 Function(Pointer<NativeEngine>)>()
external int aeph_reset_delta_t(Pointer<NativeEngine> engine);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Pointer<NativeDeltaT>,
  )
>()
external int aeph_get_delta_t(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> time,
  Pointer<NativeDeltaT> out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
  )
>()
external int aeph_prepare(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
  )
>(symbol: 'aeph_coverage')
external int _aeph_coverage(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
);

int aeph_coverage(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
) => _aeph_coverage(engine, whole(body, ErrorCode.badCode), start, end);

@Native<
  Int32 Function(Int32, Int32, Int32, Int32, Int32, Double, Pointer<NativeTime>)
>(symbol: 'aeph_time_from_utc')
external int _aeph_time_from_utc(
  int year,
  int month,
  int day,
  int hour,
  int minute,
  double second,
  Pointer<NativeTime> out,
);

int aeph_time_from_utc(
  int year,
  int month,
  int day,
  int hour,
  int minute,
  double second,
  Pointer<NativeTime> out,
) => _aeph_time_from_utc(
  whole(year, ErrorCode.invalidDate),
  whole(month, ErrorCode.invalidDate),
  whole(day, ErrorCode.invalidDate),
  whole(hour, ErrorCode.invalidDate),
  whole(minute, ErrorCode.invalidDate),
  second,
  out,
);

@Native<
  Int32 Function(
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    Double,
    Double,
    Pointer<NativeTime>,
  )
>(symbol: 'aeph_time_from_local')
external int _aeph_time_from_local(
  int year,
  int month,
  int day,
  int hour,
  int minute,
  double second,
  double utcOffsetHours,
  Pointer<NativeTime> out,
);

int aeph_time_from_local(
  int year,
  int month,
  int day,
  int hour,
  int minute,
  double second,
  double utcOffsetHours,
  Pointer<NativeTime> out,
) => _aeph_time_from_local(
  whole(year, ErrorCode.invalidDate),
  whole(month, ErrorCode.invalidDate),
  whole(day, ErrorCode.invalidDate),
  whole(hour, ErrorCode.invalidDate),
  whole(minute, ErrorCode.invalidDate),
  second,
  utcOffsetHours,
  out,
);

@Native<
  Int32 Function(
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    Double,
    Int32,
    Pointer<NativeTime>,
  )
>(symbol: 'aeph_time_from_calendar')
external int _aeph_time_from_calendar(
  int scale,
  int year,
  int month,
  int day,
  int hour,
  int minute,
  double second,
  int calendar,
  Pointer<NativeTime> out,
);

int aeph_time_from_calendar(
  int scale,
  int year,
  int month,
  int day,
  int hour,
  int minute,
  double second,
  int calendar,
  Pointer<NativeTime> out,
) => _aeph_time_from_calendar(
  whole(scale, ErrorCode.badCode),
  whole(year, ErrorCode.invalidDate),
  whole(month, ErrorCode.invalidDate),
  whole(day, ErrorCode.invalidDate),
  whole(hour, ErrorCode.invalidDate),
  whole(minute, ErrorCode.invalidDate),
  second,
  whole(calendar, ErrorCode.badCode),
  out,
);

@Native<Int32 Function(Int32, Double, Double, Pointer<NativeTime>)>(
  symbol: 'aeph_time_from_jd',
)
external int _aeph_time_from_jd(
  int scale,
  double jd1,
  double jd2,
  Pointer<NativeTime> out,
);

int aeph_time_from_jd(
  int scale,
  double jd1,
  double jd2,
  Pointer<NativeTime> out,
) => _aeph_time_from_jd(whole(scale, ErrorCode.badCode), jd1, jd2, out);

@Native<Int32 Function(Pointer<NativeTime>, Double, Pointer<NativeTime>)>()
external int aeph_time_add_seconds(
  Pointer<NativeTime> time,
  double seconds,
  Pointer<NativeTime> out,
);

@Native<Int32 Function(Pointer<NativeTime>, Pointer<NativeDateTime>)>()
external int aeph_time_to_utc(
  Pointer<NativeTime> time,
  Pointer<NativeDateTime> out,
);

@Native<Int32 Function(Pointer<NativeTime>, Double, Pointer<NativeDateTime>)>()
external int aeph_time_to_local(
  Pointer<NativeTime> time,
  double utcOffsetHours,
  Pointer<NativeDateTime> out,
);

@Native<
  Int32 Function(Pointer<NativeTime>, Int32, Int32, Pointer<NativeDateTime>)
>(symbol: 'aeph_time_to_calendar')
external int _aeph_time_to_calendar(
  Pointer<NativeTime> time,
  int scale,
  int calendar,
  Pointer<NativeDateTime> out,
);

int aeph_time_to_calendar(
  Pointer<NativeTime> time,
  int scale,
  int calendar,
  Pointer<NativeDateTime> out,
) => _aeph_time_to_calendar(
  time,
  whole(scale, ErrorCode.badCode),
  whole(calendar, ErrorCode.badCode),
  out,
);

@Native<
  Int32 Function(Pointer<NativeTime>, Int32, Pointer<Double>, Pointer<Double>)
>(symbol: 'aeph_time_to_jd')
external int _aeph_time_to_jd(
  Pointer<NativeTime> time,
  int scale,
  Pointer<Double> jd1,
  Pointer<Double> jd2,
);

int aeph_time_to_jd(
  Pointer<NativeTime> time,
  int scale,
  Pointer<Double> jd1,
  Pointer<Double> jd2,
) => _aeph_time_to_jd(time, whole(scale, ErrorCode.badCode), jd1, jd2);

@Native<Int32 Function(Int32, Int32, Int32, Int32, Pointer<Double>)>(
  symbol: 'aeph_date_to_jd',
)
external int _aeph_date_to_jd(
  int year,
  int month,
  int day,
  int calendar,
  Pointer<Double> out,
);

int aeph_date_to_jd(
  int year,
  int month,
  int day,
  int calendar,
  Pointer<Double> out,
) => _aeph_date_to_jd(
  whole(year, ErrorCode.invalidDate),
  whole(month, ErrorCode.invalidDate),
  whole(day, ErrorCode.invalidDate),
  whole(calendar, ErrorCode.badCode),
  out,
);

@Native<Int32 Function(Double, Double, Int32, Pointer<NativeDateTime>)>(
  symbol: 'aeph_jd_to_date',
)
external int _aeph_jd_to_date(
  double jd1,
  double jd2,
  int calendar,
  Pointer<NativeDateTime> out,
);

int aeph_jd_to_date(
  double jd1,
  double jd2,
  int calendar,
  Pointer<NativeDateTime> out,
) => _aeph_jd_to_date(jd1, jd2, whole(calendar, ErrorCode.badCode), out);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<Int32>,
    Size,
    Pointer<NativeTime>,
    Pointer<NativePlace>,
    Pointer<NativeZodiac>,
    Pointer<NativePosition>,
  )
>()
external int aeph_positions(
  Pointer<NativeEngine> engine,
  Pointer<Int32> bodies,
  int count,
  Pointer<NativeTime> time,
  Pointer<NativePlace> place,
  Pointer<NativeZodiac> zodiac,
  Pointer<NativePosition> out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativePlace>,
    Pointer<NativeZodiac>,
    Pointer<NativePosition>,
  )
>(symbol: 'aeph_get_position')
external int _aeph_get_position(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  Pointer<NativePlace> place,
  Pointer<NativeZodiac> zodiac,
  Pointer<NativePosition> out,
);

int aeph_get_position(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  Pointer<NativePlace> place,
  Pointer<NativeZodiac> zodiac,
  Pointer<NativePosition> out,
) => _aeph_get_position(
  engine,
  whole(body, ErrorCode.badCode),
  time,
  place,
  zodiac,
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Int32,
    Pointer<NativeTime>,
    Int32,
    Int32,
    Pointer<NativeState>,
  )
>(symbol: 'aeph_observe')
external int _aeph_observe(
  Pointer<NativeEngine> engine,
  int body,
  int center,
  Pointer<NativeTime> time,
  int correction,
  int frame,
  Pointer<NativeState> out,
);

int aeph_observe(
  Pointer<NativeEngine> engine,
  int body,
  int center,
  Pointer<NativeTime> time,
  int correction,
  int frame,
  Pointer<NativeState> out,
) => _aeph_observe(
  engine,
  whole(body, ErrorCode.badCode),
  whole(center, ErrorCode.badCode),
  time,
  whole(correction, ErrorCode.badCode),
  whole(frame, ErrorCode.badCode),
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Int32,
    Int32,
    Pointer<NativeState>,
  )
>(symbol: 'aeph_observe_at')
external int _aeph_observe_at(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  int correction,
  int frame,
  Pointer<NativeState> out,
);

int aeph_observe_at(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  int correction,
  int frame,
  Pointer<NativeState> out,
) => _aeph_observe_at(
  engine,
  whole(body, ErrorCode.badCode),
  place,
  time,
  whole(correction, ErrorCode.badCode),
  whole(frame, ErrorCode.badCode),
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativeZodiac>,
    Pointer<Double>,
  )
>(symbol: 'aeph_heliocentric_longitude')
external int _aeph_heliocentric_longitude(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  Pointer<NativeZodiac> zodiac,
  Pointer<Double> out,
);

int aeph_heliocentric_longitude(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  Pointer<NativeZodiac> zodiac,
  Pointer<Double> out,
) => _aeph_heliocentric_longitude(
  engine,
  whole(body, ErrorCode.badCode),
  time,
  zodiac,
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativeAppearance>,
  )
>(symbol: 'aeph_get_appearance')
external int _aeph_get_appearance(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  Pointer<NativeAppearance> out,
);

int aeph_get_appearance(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  Pointer<NativeAppearance> out,
) => _aeph_get_appearance(engine, whole(body, ErrorCode.badCode), time, out);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Int32,
    Pointer<NativeOrbit>,
  )
>(symbol: 'aeph_get_orbit')
external int _aeph_get_orbit(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  int frame,
  Pointer<NativeOrbit> out,
);

int aeph_get_orbit(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  int frame,
  Pointer<NativeOrbit> out,
) => _aeph_get_orbit(
  engine,
  whole(body, ErrorCode.badCode),
  time,
  whole(frame, ErrorCode.badCode),
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Int32,
    Pointer<NativeZodiac>,
    Pointer<NativeHouses>,
  )
>(symbol: 'aeph_get_houses')
external int _aeph_get_houses(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  int system,
  Pointer<NativeZodiac> zodiac,
  Pointer<NativeHouses> out,
);

int aeph_get_houses(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  int system,
  Pointer<NativeZodiac> zodiac,
  Pointer<NativeHouses> out,
) => _aeph_get_houses(
  engine,
  place,
  time,
  whole(system, ErrorCode.badCode),
  zodiac,
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Int32,
    Pointer<NativeZodiac>,
    Pointer<NativeHouseSpeeds>,
  )
>(symbol: 'aeph_get_house_speeds')
external int _aeph_get_house_speeds(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  int system,
  Pointer<NativeZodiac> zodiac,
  Pointer<NativeHouseSpeeds> out,
);

int aeph_get_house_speeds(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  int system,
  Pointer<NativeZodiac> zodiac,
  Pointer<NativeHouseSpeeds> out,
) => _aeph_get_house_speeds(
  engine,
  place,
  time,
  whole(system, ErrorCode.badCode),
  zodiac,
  out,
);

@Native<Int32 Function(Pointer<NativeHouses>, Double, Pointer<Double>)>()
external int aeph_house_of(
  Pointer<NativeHouses> houses,
  double longitudeDeg,
  Pointer<Double> out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Int32,
    Pointer<Double>,
  )
>(symbol: 'aeph_house_position')
external int _aeph_house_position(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  int system,
  Pointer<Double> out,
);

int aeph_house_position(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  int system,
  Pointer<Double> out,
) => _aeph_house_position(
  engine,
  whole(body, ErrorCode.badCode),
  place,
  time,
  whole(system, ErrorCode.badCode),
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Pointer<Double>,
  )
>(symbol: 'aeph_gauquelin_sector')
external int _aeph_gauquelin_sector(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  Pointer<Double> out,
);

int aeph_gauquelin_sector(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  Pointer<Double> out,
) => _aeph_gauquelin_sector(
  engine,
  whole(body, ErrorCode.badCode),
  place,
  time,
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeZodiac>,
    Pointer<NativeTime>,
    Pointer<NativeAyanamshaValue>,
  )
>()
external int aeph_get_ayanamsha(
  Pointer<NativeZodiac> zodiac,
  Pointer<NativeTime> time,
  Pointer<NativeAyanamshaValue> out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Double,
    Pointer<Double>,
  )
>()
external int aeph_sidereal_time(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> time,
  double longitudeDeg,
  Pointer<Double> out,
);

@Native<
  Int32 Function(Pointer<NativeEngine>, Pointer<NativeTime>, Pointer<Double>)
>()
external int aeph_equation_of_time(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> time,
  Pointer<Double> out,
);

@Native<Int32 Function()>()
external int aeph_star_count();

@Native<Int32 Function(Int32, Pointer<NativeNamedStar>)>(symbol: 'aeph_star_at')
external int _aeph_star_at(int index, Pointer<NativeNamedStar> out);

int aeph_star_at(int index, Pointer<NativeNamedStar> out) =>
    _aeph_star_at(whole(index, ErrorCode.badCode), out);

@Native<Int32 Function(Pointer<Char>, Pointer<NativeNamedStar>)>()
external int aeph_find_star(Pointer<Char> name, Pointer<NativeNamedStar> out);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativePlace>,
    Pointer<NativeConstellation>,
  )
>(symbol: 'aeph_get_constellation')
external int _aeph_get_constellation(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  Pointer<NativePlace> place,
  Pointer<NativeConstellation> out,
);

int aeph_get_constellation(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> time,
  Pointer<NativePlace> place,
  Pointer<NativeConstellation> out,
) => _aeph_get_constellation(
  engine,
  whole(body, ErrorCode.badCode),
  time,
  place,
  out,
);

@Native<Int32 Function(Double, Double, Pointer<NativeConstellation>)>()
external int aeph_find_constellation(
  double rightAscensionDeg,
  double declinationDeg,
  Pointer<NativeConstellation> out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeStar>,
    Pointer<NativeTime>,
    Pointer<NativePlace>,
    Pointer<NativeZodiac>,
    Pointer<NativePosition>,
  )
>()
external int aeph_star_position(
  Pointer<NativeEngine> engine,
  Pointer<NativeStar> star,
  Pointer<NativeTime> time,
  Pointer<NativePlace> place,
  Pointer<NativeZodiac> zodiac,
  Pointer<NativePosition> out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeElements>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeSmallBody>>,
  )
>()
external int aeph_small_body_open(
  Pointer<NativeEngine> engine,
  Pointer<NativeElements> elements,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeSmallBody>> out,
);

@Native<Void Function(Pointer<NativeSmallBody>)>()
external void aeph_small_body_close(Pointer<NativeSmallBody> smallBody);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeSmallBody>,
    Pointer<NativeTime>,
    Pointer<NativePlace>,
    Pointer<NativeZodiac>,
    Pointer<NativePosition>,
  )
>()
external int aeph_small_body_position(
  Pointer<NativeEngine> engine,
  Pointer<NativeSmallBody> smallBody,
  Pointer<NativeTime> time,
  Pointer<NativePlace> place,
  Pointer<NativeZodiac> zodiac,
  Pointer<NativePosition> out,
);

@Native<Int32 Function(Int32, Pointer<Char>, Size)>(symbol: 'aeph_body_name')
external int _aeph_body_name(int body, Pointer<Char> buffer, int capacity);

int aeph_body_name(int body, Pointer<Char> buffer, int capacity) =>
    _aeph_body_name(whole(body, ErrorCode.badCode), buffer, capacity);

@Native<Int32 Function(Pointer<Char>, Pointer<Int32>)>()
external int aeph_body_from_name(Pointer<Char> name, Pointer<Int32> out);

@Native<Int32 Function(Int32, Pointer<Char>, Size)>(
  symbol: 'aeph_house_system_name',
)
external int _aeph_house_system_name(
  int system,
  Pointer<Char> buffer,
  int capacity,
);

int aeph_house_system_name(int system, Pointer<Char> buffer, int capacity) =>
    _aeph_house_system_name(whole(system, ErrorCode.badCode), buffer, capacity);

@Native<Int32 Function(Pointer<Char>, Pointer<Int32>)>()
external int aeph_house_system_from_name(
  Pointer<Char> name,
  Pointer<Int32> out,
);

@Native<Int32 Function(Int32, Pointer<Char>, Size)>(
  symbol: 'aeph_ayanamsha_name',
)
external int _aeph_ayanamsha_name(
  int ayanamsha,
  Pointer<Char> buffer,
  int capacity,
);

int aeph_ayanamsha_name(int ayanamsha, Pointer<Char> buffer, int capacity) =>
    _aeph_ayanamsha_name(whole(ayanamsha, ErrorCode.badCode), buffer, capacity);

@Native<Int32 Function(Pointer<Char>, Pointer<Int32>)>()
external int aeph_ayanamsha_from_name(Pointer<Char> name, Pointer<Int32> out);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Double,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<NativeZodiac>,
    Pointer<Pointer<NativeIngress>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_ingresses')
external int _aeph_ingresses(
  Pointer<NativeEngine> engine,
  int body,
  double divisionDeg,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeZodiac> zodiac,
  Pointer<Pointer<NativeIngress>> out,
  Pointer<Size> count,
);

int aeph_ingresses(
  Pointer<NativeEngine> engine,
  int body,
  double divisionDeg,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeZodiac> zodiac,
  Pointer<Pointer<NativeIngress>> out,
  Pointer<Size> count,
) => _aeph_ingresses(
  engine,
  whole(body, ErrorCode.badCode),
  divisionDeg,
  start,
  end,
  zodiac,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Double,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<NativeZodiac>,
    Pointer<Pointer<NativeEventTime>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_longitude_crossings')
external int _aeph_longitude_crossings(
  Pointer<NativeEngine> engine,
  int body,
  double longitudeDeg,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeZodiac> zodiac,
  Pointer<Pointer<NativeEventTime>> out,
  Pointer<Size> count,
);

int aeph_longitude_crossings(
  Pointer<NativeEngine> engine,
  int body,
  double longitudeDeg,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeZodiac> zodiac,
  Pointer<Pointer<NativeEventTime>> out,
  Pointer<Size> count,
) => _aeph_longitude_crossings(
  engine,
  whole(body, ErrorCode.badCode),
  longitudeDeg,
  start,
  end,
  zodiac,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Double,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<NativeZodiac>,
    Pointer<Pointer<NativeEventTime>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_heliocentric_crossings')
external int _aeph_heliocentric_crossings(
  Pointer<NativeEngine> engine,
  int body,
  double longitudeDeg,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeZodiac> zodiac,
  Pointer<Pointer<NativeEventTime>> out,
  Pointer<Size> count,
);

int aeph_heliocentric_crossings(
  Pointer<NativeEngine> engine,
  int body,
  double longitudeDeg,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeZodiac> zodiac,
  Pointer<Pointer<NativeEventTime>> out,
  Pointer<Size> count,
) => _aeph_heliocentric_crossings(
  engine,
  whole(body, ErrorCode.badCode),
  longitudeDeg,
  start,
  end,
  zodiac,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Int32,
    Double,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeEventTime>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_aspects')
external int _aeph_aspects(
  Pointer<NativeEngine> engine,
  int a,
  int b,
  double angleDeg,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeEventTime>> out,
  Pointer<Size> count,
);

int aeph_aspects(
  Pointer<NativeEngine> engine,
  int a,
  int b,
  double angleDeg,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeEventTime>> out,
  Pointer<Size> count,
) => _aeph_aspects(
  engine,
  whole(a, ErrorCode.badCode),
  whole(b, ErrorCode.badCode),
  angleDeg,
  start,
  end,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<Int32>,
    Size,
    Pointer<Double>,
    Size,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeAspect>>,
    Pointer<Size>,
  )
>()
external int aeph_all_aspects(
  Pointer<NativeEngine> engine,
  Pointer<Int32> bodies,
  int bodyCount,
  Pointer<Double> anglesDeg,
  int angleCount,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeAspect>> out,
  Pointer<Size> count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeMoonPhase>>,
    Pointer<Size>,
  )
>()
external int aeph_moon_phases(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeMoonPhase>> out,
  Pointer<Size> count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeSeason>>,
    Pointer<Size>,
  )
>()
external int aeph_seasons(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeSeason>> out,
  Pointer<Size> count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<NativeZodiac>,
    Pointer<Pointer<NativeStation>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_stations')
external int _aeph_stations(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeZodiac> zodiac,
  Pointer<Pointer<NativeStation>> out,
  Pointer<Size> count,
);

int aeph_stations(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeZodiac> zodiac,
  Pointer<Pointer<NativeStation>> out,
  Pointer<Size> count,
) => _aeph_stations(
  engine,
  whole(body, ErrorCode.badCode),
  start,
  end,
  zodiac,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeDistanceExtreme>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_closest_and_farthest')
external int _aeph_closest_and_farthest(
  Pointer<NativeEngine> engine,
  int body,
  int center,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeDistanceExtreme>> out,
  Pointer<Size> count,
);

int aeph_closest_and_farthest(
  Pointer<NativeEngine> engine,
  int body,
  int center,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeDistanceExtreme>> out,
  Pointer<Size> count,
) => _aeph_closest_and_farthest(
  engine,
  whole(body, ErrorCode.badCode),
  whole(center, ErrorCode.badCode),
  start,
  end,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeLatitudeEvent>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_node_crossings')
external int _aeph_node_crossings(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeLatitudeEvent>> out,
  Pointer<Size> count,
);

int aeph_node_crossings(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeLatitudeEvent>> out,
  Pointer<Size> count,
) => _aeph_node_crossings(
  engine,
  whole(body, ErrorCode.badCode),
  start,
  end,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeLatitudeEvent>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_latitude_extremes')
external int _aeph_latitude_extremes(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeLatitudeEvent>> out,
  Pointer<Size> count,
);

int aeph_latitude_extremes(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeLatitudeEvent>> out,
  Pointer<Size> count,
) => _aeph_latitude_extremes(
  engine,
  whole(body, ErrorCode.badCode),
  start,
  end,
  out,
  count,
);

@Native<Int32 Function(Int32, Pointer<NativeRiseSetOptions>)>(
  symbol: 'aeph_twilight_options',
)
external int _aeph_twilight_options(
  int twilight,
  Pointer<NativeRiseSetOptions> out,
);

int aeph_twilight_options(int twilight, Pointer<NativeRiseSetOptions> out) =>
    _aeph_twilight_options(whole(twilight, ErrorCode.badCode), out);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Int32,
    Pointer<NativeRiseSetOptions>,
    Pointer<NativeRiseSetEvent>,
  )
>(symbol: 'aeph_next_rise_set')
external int _aeph_next_rise_set(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativePlace> place,
  Pointer<NativeTime> after,
  int kind,
  Pointer<NativeRiseSetOptions> options,
  Pointer<NativeRiseSetEvent> out,
);

int aeph_next_rise_set(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativePlace> place,
  Pointer<NativeTime> after,
  int kind,
  Pointer<NativeRiseSetOptions> options,
  Pointer<NativeRiseSetEvent> out,
) => _aeph_next_rise_set(
  engine,
  whole(body, ErrorCode.badCode),
  place,
  after,
  whole(kind, ErrorCode.badCode),
  options,
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeStar>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<NativeRiseSetOptions>,
    Pointer<Pointer<NativeRiseSetEvent>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_rise_set')
external int _aeph_rise_set(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeRiseSetOptions> options,
  Pointer<Pointer<NativeRiseSetEvent>> out,
  Pointer<Size> count,
);

int aeph_rise_set(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<NativeRiseSetOptions> options,
  Pointer<Pointer<NativeRiseSetEvent>> out,
  Pointer<Size> count,
) => _aeph_rise_set(
  engine,
  whole(body, ErrorCode.badCode),
  star,
  place,
  start,
  end,
  options,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeStar>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Pointer<NativeHorizontal>,
  )
>(symbol: 'aeph_altitude_azimuth')
external int _aeph_altitude_azimuth(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  Pointer<NativeHorizontal> out,
);

int aeph_altitude_azimuth(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  Pointer<NativeHorizontal> out,
) => _aeph_altitude_azimuth(
  engine,
  whole(body, ErrorCode.badCode),
  star,
  place,
  time,
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeSolarEclipse>>,
    Pointer<Size>,
  )
>()
external int aeph_solar_eclipses(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeSolarEclipse>> out,
  Pointer<Size> count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeLocalSolarEclipse>>,
    Pointer<Size>,
  )
>()
external int aeph_solar_eclipses_at(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeLocalSolarEclipse>> out,
  Pointer<Size> count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Pointer<NativeSolarEclipseView>,
  )
>()
external int aeph_get_solar_eclipse_view(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> time,
  Pointer<NativeSolarEclipseView> out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Pointer<NativeCentralPoint>,
  )
>()
external int aeph_solar_eclipse_center(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> time,
  Pointer<NativeCentralPoint> out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Pointer<NativePathLimits>,
  )
>()
external int aeph_solar_eclipse_limits(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> time,
  Pointer<NativePathLimits> out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Int32,
    Pointer<Pointer<NativeLunarEclipse>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_lunar_eclipses')
external int _aeph_lunar_eclipses(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  int shadow,
  Pointer<Pointer<NativeLunarEclipse>> out,
  Pointer<Size> count,
);

int aeph_lunar_eclipses(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  int shadow,
  Pointer<Pointer<NativeLunarEclipse>> out,
  Pointer<Size> count,
) => _aeph_lunar_eclipses(
  engine,
  start,
  end,
  whole(shadow, ErrorCode.badCode),
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Int32,
    Pointer<Pointer<NativeLocalLunarEclipse>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_lunar_eclipses_at')
external int _aeph_lunar_eclipses_at(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  int shadow,
  Pointer<Pointer<NativeLocalLunarEclipse>> out,
  Pointer<Size> count,
);

int aeph_lunar_eclipses_at(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  int shadow,
  Pointer<Pointer<NativeLocalLunarEclipse>> out,
  Pointer<Size> count,
) => _aeph_lunar_eclipses_at(
  engine,
  place,
  start,
  end,
  whole(shadow, ErrorCode.badCode),
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativeTime>,
    Int32,
    Pointer<NativeLunarEclipseView>,
  )
>(symbol: 'aeph_get_lunar_eclipse_view')
external int _aeph_get_lunar_eclipse_view(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> time,
  int shadow,
  Pointer<NativeLunarEclipseView> out,
);

int aeph_get_lunar_eclipse_view(
  Pointer<NativeEngine> engine,
  Pointer<NativeTime> time,
  int shadow,
  Pointer<NativeLunarEclipseView> out,
) => _aeph_get_lunar_eclipse_view(
  engine,
  time,
  whole(shadow, ErrorCode.badCode),
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeStar>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeOccultation>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_occultations')
external int _aeph_occultations(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeOccultation>> out,
  Pointer<Size> count,
);

int aeph_occultations(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeOccultation>> out,
  Pointer<Size> count,
) => _aeph_occultations(
  engine,
  whole(body, ErrorCode.badCode),
  star,
  start,
  end,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeStar>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeLocalOccultation>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_occultations_at')
external int _aeph_occultations_at(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeLocalOccultation>> out,
  Pointer<Size> count,
);

int aeph_occultations_at(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeLocalOccultation>> out,
  Pointer<Size> count,
) => _aeph_occultations_at(
  engine,
  whole(body, ErrorCode.badCode),
  star,
  place,
  start,
  end,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeTransit>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_transits')
external int _aeph_transits(
  Pointer<NativeEngine> engine,
  int planet,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeTransit>> out,
  Pointer<Size> count,
);

int aeph_transits(
  Pointer<NativeEngine> engine,
  int planet,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeTransit>> out,
  Pointer<Size> count,
) => _aeph_transits(
  engine,
  whole(planet, ErrorCode.badCode),
  start,
  end,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Pointer<Pointer<NativeLocalTransit>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_transits_at')
external int _aeph_transits_at(
  Pointer<NativeEngine> engine,
  int planet,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeLocalTransit>> out,
  Pointer<Size> count,
);

int aeph_transits_at(
  Pointer<NativeEngine> engine,
  int planet,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  Pointer<Pointer<NativeLocalTransit>> out,
  Pointer<Size> count,
) => _aeph_transits_at(
  engine,
  whole(planet, ErrorCode.badCode),
  place,
  start,
  end,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Int32,
    Pointer<NativeStar>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Pointer<NativeTime>,
    Double,
    Pointer<Pointer<NativeHeliacalEvent>>,
    Pointer<Size>,
  )
>(symbol: 'aeph_heliacal_events')
external int _aeph_heliacal_events(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  double arcusVisionisDeg,
  Pointer<Pointer<NativeHeliacalEvent>> out,
  Pointer<Size> count,
);

int aeph_heliacal_events(
  Pointer<NativeEngine> engine,
  int body,
  Pointer<NativeStar> star,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  Pointer<NativeTime> end,
  double arcusVisionisDeg,
  Pointer<Pointer<NativeHeliacalEvent>> out,
  Pointer<Size> count,
) => _aeph_heliacal_events(
  engine,
  whole(body, ErrorCode.badCode),
  star,
  place,
  start,
  end,
  arcusVisionisDeg,
  out,
  count,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Int32,
    Pointer<NativeCrescent>,
  )
>(symbol: 'aeph_get_crescent')
external int _aeph_get_crescent(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  int session,
  Pointer<NativeCrescent> out,
);

int aeph_get_crescent(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  int session,
  Pointer<NativeCrescent> out,
) => _aeph_get_crescent(
  engine,
  place,
  start,
  whole(session, ErrorCode.badCode),
  out,
);

@Native<
  Int32 Function(
    Pointer<NativeEngine>,
    Pointer<NativePlace>,
    Pointer<NativeTime>,
    Int32,
    Pointer<NativeCrescentOdeh>,
  )
>(symbol: 'aeph_get_crescent_odeh')
external int _aeph_get_crescent_odeh(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  int session,
  Pointer<NativeCrescentOdeh> out,
);

int aeph_get_crescent_odeh(
  Pointer<NativeEngine> engine,
  Pointer<NativePlace> place,
  Pointer<NativeTime> start,
  int session,
  Pointer<NativeCrescentOdeh> out,
) => _aeph_get_crescent_odeh(
  engine,
  place,
  start,
  whole(session, ErrorCode.badCode),
  out,
);
