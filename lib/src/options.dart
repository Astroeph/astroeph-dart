import 'dart:ffi';

import 'bindings.dart';
import 'native.dart';
import 'types.dart';

/// A place on the Earth.
final class Place {
  const Place({
    required this.latitudeDeg,
    required this.longitudeDeg,
    this.heightM = 0,
  });

  /// Degrees, north positive.
  final double latitudeDeg;

  /// Degrees, east positive.
  final double longitudeDeg;

  /// Metres above sea level.
  final double heightM;

  Pointer<NativePlace> toNative(Allocator allocator) {
    final p = allocator<NativePlace>();
    p.ref
      ..latitudeDeg = latitudeDeg
      ..longitudeDeg = longitudeDeg
      ..heightM = heightM;
    return p;
  }
}

/// A body by number, or any star by its catalogue data.
sealed class Target {
  const Target();
  const factory Target.body(Body body) = _BodyTarget;
  const factory Target.star(Star star) = _StarTarget;

  int get bodyCode;
  Pointer<NativeStar> starToNative(Allocator allocator);
}

final class _BodyTarget extends Target {
  const _BodyTarget(this.body);
  final Body body;

  @override
  int get bodyCode => body.code;
  @override
  Pointer<NativeStar> starToNative(Allocator allocator) => nullptr;
}

final class _StarTarget extends Target {
  const _StarTarget(this.star);
  final Star star;

  @override
  int get bodyCode => 0;
  @override
  Pointer<NativeStar> starToNative(Allocator allocator) {
    final p = allocator<NativeStar>();
    star.writeTo(p.ref);
    return p;
  }
}

extension StarWriting on Star {
  void writeTo(NativeStar n) {
    n
      ..raDeg = raDeg
      ..decDeg = decDeg
      ..epochJd = epochJd
      ..pmRaMasYr = pmRaMasYr
      ..pmDecMasYr = pmDecMasYr
      ..parallaxMas = parallaxMas
      ..radialVelocityKmS = radialVelocityKmS;
  }
}

/// The zodiac longitudes are measured in.
final class Zodiac {
  /// From the equinox of date.
  static const tropical = Zodiac._(0);

  const Zodiac._(this._kind, [this._epoch = 0, this._value = 0, this._star]);

  /// With a named ayanamsha.
  Zodiac.sidereal(Ayanamsha ayanamsha) : this._(ayanamsha.code);

  /// With the mean ayanamsha [valueDeg] at [epochJd] (Julian date, TT),
  /// moved by precession.
  const Zodiac.custom({required double epochJd, required double valueDeg})
    : this._(-1, epochJd, valueDeg);

  /// With the ayanamsha (year - [zeroYear]) times [arcsecPerYear].
  const Zodiac.linear({required double zeroYear, required double arcsecPerYear})
    : this._(-2, zeroYear, arcsecPerYear);

  /// With a star fixed at a sidereal longitude.
  const Zodiac.star(Star star, {required double longitudeDeg})
    : this._(-3, 0, longitudeDeg, star);

  /// With a star fixed at a polar longitude (dhruvaka).
  const Zodiac.polarStar(Star star, {required double longitudeDeg})
    : this._(-4, 0, longitudeDeg, star);

  final int _kind;
  final double _epoch;
  final double _value;
  final Star? _star;

  Pointer<NativeZodiac> toNative(Allocator allocator) {
    final p = allocator<NativeZodiac>();
    p.ref
      ..kind = whole(_kind, ErrorCode.badCode)
      ..reserved = 0
      ..epoch = _epoch
      ..value = _value;
    _star?.writeTo(p.ref.star);
    return p;
  }
}

/// How rising and setting are defined.
final class RiseSetOptions {
  const RiseSetOptions({
    this.refraction = Refraction.standard,
    this.limb = Limb.upper,
    this.horizonAltitudeDeg = 0,
    this.pressureHpa = 1010,
    this.temperatureC = 10,
  });

  /// The Sun's "rise" and "set" are the begin of morning twilight and the
  /// end of evening twilight.
  RiseSetOptions.twilight(Twilight twilight)
    : this(
        refraction: Refraction.none,
        limb: Limb.center,
        horizonAltitudeDeg: -6.0 * (twilight.code + 1),
      );

  final Refraction refraction;

  /// Edge of the disc.
  final Limb limb;

  /// Apparent altitude of the horizon, degrees.
  final double horizonAltitudeDeg;

  /// For [Refraction.bennett].
  final double pressureHpa;

  /// For [Refraction.bennett].
  final double temperatureC;

  Pointer<NativeRiseSetOptions> toNative(Allocator allocator) {
    final p = allocator<NativeRiseSetOptions>();
    p.ref
      ..refraction = whole(refraction.code, ErrorCode.badCode)
      ..limb = whole(limb.code, ErrorCode.badCode)
      ..horizonAltitudeDeg = horizonAltitudeDeg
      ..pressureHpa = pressureHpa
      ..temperatureC = temperatureC;
    return p;
  }
}

/// Orbit of an asteroid or comet (ecliptic and equinox of J2000).
final class Elements {
  const Elements({
    required this.epochJd,
    required this.perihelionDistanceAu,
    required this.eccentricity,
    required this.inclinationDeg,
    required this.nodeDeg,
    required this.argPerihelionDeg,
    required this.perihelionTimeJd,
  });

  /// Epoch, Julian date (TDB).
  final double epochJd;

  /// Semi-major axis times (1 - eccentricity), AU.
  final double perihelionDistanceAu;
  final double eccentricity;
  final double inclinationDeg;

  /// Longitude of the ascending node, degrees.
  final double nodeDeg;

  /// Argument of the perihelion, degrees.
  final double argPerihelionDeg;

  /// Perihelion passage, Julian date (TDB).
  final double perihelionTimeJd;

  Pointer<NativeElements> toNative(Allocator allocator) {
    final p = allocator<NativeElements>();
    p.ref
      ..epochJd = epochJd
      ..qAu = perihelionDistanceAu
      ..eccentricity = eccentricity
      ..iDeg = inclinationDeg
      ..nodeDeg = nodeDeg
      ..periDeg = argPerihelionDeg
      ..tpJd = perihelionTimeJd;
    return p;
  }
}
