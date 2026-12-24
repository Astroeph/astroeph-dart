// Written by tools/generate.py of astroeph-c: do not edit.

import 'dart:convert';
import 'dart:ffi';

import 'bindings.dart';
import 'time.dart';

/// Kinds of error, as in AstroEphException.code.
abstract final class ErrorCode {
  /// An argument was NaN or infinite.
  static const int notFinite = 1;

  /// The date or time of day does not exist.
  static const int invalidDate = 2;

  /// UTC is only defined from 1961; before that use UT1.
  static const int utcRange = 3;

  /// The data file is damaged or of another kind.
  static const int invalidFile = 4;

  /// The NASA file uses a segment type that cannot be read.
  static const int unsupported = 5;

  /// No loaded data covers this body at this time.
  static const int noCoverage = 6;

  /// The calculation did not converge (damaged data).
  static const int noConvergence = 7;

  /// The file could not be read.
  static const int io = 8;

  /// An argument is outside its valid range.
  static const int outOfRange = 9;

  /// No body, house system or ayanamsha has this name.
  static const int unknownName = 10;

  /// Nothing matches: no such event in the period, no such star.
  static const int notFound = 100;

  /// A required pointer was null.
  static const int nullPointer = 101;

  /// A text was not valid UTF-8.
  static const int utf8 = 102;

  /// A number does not name a body, system, ayanamsha or option.
  static const int badCode = 103;

  /// Out of memory.
  static const int memory = 104;

  /// An error inside the library; please report it.
  static const int panic = 105;
}

/// Bodies: NAIF IDs, or numbers from 2000000001 for calculated points.
extension type const Body(int code) {
  /// The Sun.
  static const Body sun = Body(10);

  /// The Moon.
  static const Body moon = Body(301);

  /// Mercury.
  static const Body mercury = Body(199);

  /// Venus.
  static const Body venus = Body(299);

  /// Earth.
  static const Body earth = Body(399);

  /// Mars.
  static const Body mars = Body(499);

  /// Jupiter: its centre. 5 is the barycenter of Jupiter and its moons.
  static const Body jupiter = Body(599);

  /// Saturn: its centre. 6 is the barycenter of Saturn and its moons.
  static const Body saturn = Body(699);

  /// Uranus.
  static const Body uranus = Body(799);

  /// Neptune.
  static const Body neptune = Body(899);

  /// Pluto: its centre. 9 is the barycenter of Pluto and its moons.
  static const Body pluto = Body(999);

  /// Earth–Moon barycenter.
  static const Body earthMoonBarycenter = Body(3);

  /// Solar System barycenter, the origin of the ephemeris.
  static const Body solarSystemBarycenter = Body(0);

  /// Chiron.
  static const Body chiron = Body(20002060);

  /// Ceres.
  static const Body ceres = Body(20000001);

  /// Pallas.
  static const Body pallas = Body(20000002);

  /// Juno.
  static const Body juno = Body(20000003);

  /// Vesta.
  static const Body vesta = Body(20000004);

  /// Pholus.
  static const Body pholus = Body(20005145);

  /// Eris.
  static const Body eris = Body(20136199);

  /// Sedna.
  static const Body sedna = Body(20090377);

  /// Haumea.
  static const Body haumea = Body(20136108);

  /// Makemake.
  static const Body makemake = Body(20136472);

  /// Quaoar.
  static const Body quaoar = Body(20050000);

  /// Orcus.
  static const Body orcus = Body(20090482);

  /// Nessus.
  static const Body nessus = Body(20007066);

  /// Chariklo.
  static const Body chariklo = Body(20010199);

  /// Eros.
  static const Body eros = Body(20000433);

  /// Psyche.
  static const Body psyche = Body(20000016);

  /// Hygiea.
  static const Body hygiea = Body(20000010);

  /// Astraea.
  static const Body astraea = Body(20000005);

  /// The asteroid Lilith (1181); not the Moon's apogee of the same name.
  static const Body asteroidLilith = Body(20001181);

  /// The Moon's true (osculating) ascending node: Rahu.
  static const Body trueNode = Body(2000000001);

  /// The Moon's mean ascending node: mean Rahu.
  static const Body meanNode = Body(2000000002);

  /// The Moon's mean apogee: Lilith, the Black Moon.
  static const Body lilith = Body(2000000003);

  /// The Moon's osculating apogee ("true" Lilith), which swings up to 30°
  /// around the mean one.
  static const Body trueLilith = Body(2000000004);

  /// The Moon's apogee interpolated between its actual passages, up to about
  /// 5° from the mean one ("interpolated" or "natural" Lilith). Needs data for
  /// about six and a half months on each side.
  static const Body interpolatedLilith = Body(2000000005);

  /// Hypothetical: Cupido (Hamburg School).
  static const Body cupido = Body(2000000006);

  /// Hypothetical: Hades (Hamburg School).
  static const Body hades = Body(2000000007);

  /// Hypothetical: Zeus (Hamburg School).
  static const Body zeus = Body(2000000008);

  /// Hypothetical: Kronos (Hamburg School).
  static const Body kronos = Body(2000000009);

  /// Hypothetical: Apollon (Hamburg School).
  static const Body apollon = Body(2000000010);

  /// Hypothetical: Admetos (Hamburg School).
  static const Body admetos = Body(2000000011);

  /// Hypothetical: Vulkanus (Hamburg School).
  static const Body vulkanus = Body(2000000012);

  /// Hypothetical: Poseidon (Hamburg School).
  static const Body poseidon = Body(2000000013);

  /// Hypothetical: Transpluto (Sevin 1946).
  static const Body transpluto = Body(2000000014);

  /// All of them.
  static const List<Body> values = [
    sun,
    moon,
    mercury,
    venus,
    earth,
    mars,
    jupiter,
    saturn,
    uranus,
    neptune,
    pluto,
    earthMoonBarycenter,
    solarSystemBarycenter,
    chiron,
    ceres,
    pallas,
    juno,
    vesta,
    pholus,
    eris,
    sedna,
    haumea,
    makemake,
    quaoar,
    orcus,
    nessus,
    chariklo,
    eros,
    psyche,
    hygiea,
    astraea,
    asteroidLilith,
    trueNode,
    meanNode,
    lilith,
    trueLilith,
    interpolatedLilith,
    cupido,
    hades,
    zeus,
    kronos,
    apollon,
    admetos,
    vulkanus,
    poseidon,
    transpluto,
  ];
}

/// House systems.
extension type const HouseSystem(int code) {
  /// Whole-sign houses.
  static const HouseSystem wholeSign = HouseSystem(1);

  /// Equal houses from the Ascendant.
  static const HouseSystem equal = HouseSystem(2);

  /// Equal houses from the MC.
  static const HouseSystem equalMc = HouseSystem(3);

  /// Equal houses with the Ascendant in the middle of house 1.
  static const HouseSystem vehlow = HouseSystem(4);

  /// Porphyry (trisected quadrants).
  static const HouseSystem porphyry = HouseSystem(5);

  /// Sripati (midpoints of Porphyry cusps).
  static const HouseSystem sripati = HouseSystem(6);

  /// Placidus (time-trisected semi-arcs of each degree).
  static const HouseSystem placidus = HouseSystem(7);

  /// Koch (birthplace system).
  static const HouseSystem koch = HouseSystem(8);

  /// Regiomontanus (equator divided).
  static const HouseSystem regiomontanus = HouseSystem(9);

  /// Campanus (prime vertical divided).
  static const HouseSystem campanus = HouseSystem(10);

  /// Alcabitius (semi-arc of the Ascendant divided).
  static const HouseSystem alcabitius = HouseSystem(11);

  /// Meridian / axial (equator projected along hour circles).
  static const HouseSystem meridian = HouseSystem(12);

  /// Morinus (equator projected along ecliptic meridians).
  static const HouseSystem morinus = HouseSystem(13);

  /// Topocentric (Polich–Page).
  static const HouseSystem topocentric = HouseSystem(14);

  /// Equal houses from 0° Aries (natural houses).
  static const HouseSystem equalAries = HouseSystem(15);

  /// Carter's poli-equatorial houses.
  static const HouseSystem carter = HouseSystem(16);

  /// Krusinski–Pisa (circle through Ascendant and zenith).
  static const HouseSystem krusinski = HouseSystem(17);

  /// Horizontal / azimuthal (horizon divided by vertical circles).
  static const HouseSystem horizontal = HouseSystem(18);

  /// APC: Ascendant parallel circle (Knegt).
  static const HouseSystem apc = HouseSystem(19);

  /// Pullen sinusoidal delta.
  static const HouseSystem pullenSd = HouseSystem(20);

  /// Pullen sinusoidal ratio.
  static const HouseSystem pullenSr = HouseSystem(21);

  /// Sunshine (Makransky).
  static const HouseSystem sunshine = HouseSystem(22);

  /// All of them.
  static const List<HouseSystem> values = [
    wholeSign,
    equal,
    equalMc,
    vehlow,
    porphyry,
    sripati,
    placidus,
    koch,
    regiomontanus,
    campanus,
    alcabitius,
    meridian,
    morinus,
    topocentric,
    equalAries,
    carter,
    krusinski,
    horizontal,
    apc,
    pullenSd,
    pullenSr,
    sunshine,
  ];
}

/// Ayanamshas.
extension type const Ayanamsha(int code) {
  /// Lahiri.
  static const Ayanamsha lahiri = Ayanamsha(1);

  /// Fagan-Bradley.
  static const Ayanamsha faganBradley = Ayanamsha(2);

  /// Sri Yukteshwar.
  static const Ayanamsha yukteshwar = Ayanamsha(3);

  /// B. V. Raman.
  static const Ayanamsha raman = Ayanamsha(4);

  /// Krishnamurti (KP).
  static const Ayanamsha krishnamurti = Ayanamsha(5);

  /// True Chitra.
  static const Ayanamsha trueChitra = Ayanamsha(6);

  /// True Revati.
  static const Ayanamsha trueRevati = Ayanamsha(7);

  /// True Pushya.
  static const Ayanamsha truePushya = Ayanamsha(8);

  /// True Mula.
  static const Ayanamsha trueMula = Ayanamsha(9);

  /// Aldebaran 15 Taurus.
  static const Ayanamsha aldebaran15Tau = Ayanamsha(10);

  /// Galactic Centre 0 Sagittarius.
  static const Ayanamsha galacticCenter0Sag = Ayanamsha(11);

  /// Galactic Centre mid-Mula (Wilhelm).
  static const Ayanamsha galacticCenterMidMula = Ayanamsha(12);

  /// Galactic Centre 0 Capricorn (Cochrane).
  static const Ayanamsha galacticCenter0Cap = Ayanamsha(13);

  /// Galactic equator node 0 Sagittarius.
  static const Ayanamsha galacticEquator0Sag = Ayanamsha(14);

  /// Babylonian (Huber).
  static const Ayanamsha babylonianHuber = Ayanamsha(15);

  /// Babylonian (Britton).
  static const Ayanamsha babylonianBritton = Ayanamsha(16);

  /// Surya Siddhanta (libration).
  static const Ayanamsha suryaSiddhantaLibration = Ayanamsha(17);

  /// J2000.
  static const Ayanamsha j2000 = Ayanamsha(18);

  /// J1900.
  static const Ayanamsha j1900 = Ayanamsha(19);

  /// B1950.
  static const Ayanamsha b1950 = Ayanamsha(20);

  /// Babylonian (Kugler).
  static const Ayanamsha babylonianKugler = Ayanamsha(21);

  /// Lahiri (Indian Astronomical Ephemeris).
  static const Ayanamsha lahiriIae = Ayanamsha(22);

  /// DeLuce.
  static const Ayanamsha deLuce = Ayanamsha(23);

  /// Surya Siddhanta (Chitra).
  static const Ayanamsha suryaSiddhantaChitra = Ayanamsha(24);

  /// Surya Siddhanta (Revati).
  static const Ayanamsha suryaSiddhantaRevati = Ayanamsha(25);

  /// Chandra Hari (AD 238).
  static const Ayanamsha chandraHari = Ayanamsha(26);

  /// True Sheoran.
  static const Ayanamsha trueSheoran = Ayanamsha(27);

  /// Hipparchus (-127).
  static const Ayanamsha hipparchus = Ayanamsha(28);

  /// Aryabhata (499).
  static const Ayanamsha aryabhata = Ayanamsha(29);

  /// Babylonian (Kugler 2).
  static const Ayanamsha babylonianKugler2 = Ayanamsha(30);

  /// Babylonian (Kugler 3).
  static const Ayanamsha babylonianKugler3 = Ayanamsha(31);

  /// Djwhal Khul.
  static const Ayanamsha djwhalKhul = Ayanamsha(32);

  /// Galactic Centre (Gil Brand).
  static const Ayanamsha galacticCenterGilBrand = Ayanamsha(33);

  /// Galactic equator (Fiorenza).
  static const Ayanamsha galacticEquatorFiorenza = Ayanamsha(34);

  /// Lahiri (1940, Panchanga Darpan).
  static const Ayanamsha lahiri1940 = Ayanamsha(35);

  /// Lahiri (VP285).
  static const Ayanamsha lahiriVp285 = Ayanamsha(36);

  /// KP (Senthilathiban).
  static const Ayanamsha krishnamurtiSenthilathiban = Ayanamsha(37);

  /// Aryabhata (499, mean Sun).
  static const Ayanamsha aryabhataMeanSun = Ayanamsha(38);

  /// Surya Siddhanta (mean Sun).
  static const Ayanamsha suryaSiddhantaMeanSun = Ayanamsha(39);

  /// Galactic equator mid-Mula.
  static const Ayanamsha galacticEquatorMidMula = Ayanamsha(40);

  /// Galactic equator 0 Sagittarius (2017 pole).
  static const Ayanamsha galacticEquatorModern0Sag = Ayanamsha(41);

  /// Aryabhata (522, Saka 444).
  static const Ayanamsha aryabhata522 = Ayanamsha(42);

  /// All of them.
  static const List<Ayanamsha> values = [
    lahiri,
    faganBradley,
    yukteshwar,
    raman,
    krishnamurti,
    trueChitra,
    trueRevati,
    truePushya,
    trueMula,
    aldebaran15Tau,
    galacticCenter0Sag,
    galacticCenterMidMula,
    galacticCenter0Cap,
    galacticEquator0Sag,
    babylonianHuber,
    babylonianBritton,
    suryaSiddhantaLibration,
    j2000,
    j1900,
    b1950,
    babylonianKugler,
    lahiriIae,
    deLuce,
    suryaSiddhantaChitra,
    suryaSiddhantaRevati,
    chandraHari,
    trueSheoran,
    hipparchus,
    aryabhata,
    babylonianKugler2,
    babylonianKugler3,
    djwhalKhul,
    galacticCenterGilBrand,
    galacticEquatorFiorenza,
    lahiri1940,
    lahiriVp285,
    krishnamurtiSenthilathiban,
    aryabhataMeanSun,
    suryaSiddhantaMeanSun,
    galacticEquatorMidMula,
    galacticEquatorModern0Sag,
    aryabhata522,
  ];
}

/// Time scales.
extension type const TimeScale(int code) {
  /// Terrestrial Time.
  static const TimeScale tt = TimeScale(0);

  /// Barycentric Dynamical Time (the JPL ephemeris time argument).
  static const TimeScale tdb = TimeScale(1);

  /// Universal Time UT1 (Earth rotation).
  static const TimeScale ut1 = TimeScale(2);

  /// All of them.
  static const List<TimeScale> values = [tt, tdb, ut1];
}

/// Calendars.
extension type const Calendar(int code) {
  /// Julian calendar before 1582-10-15 and Gregorian from then on, as used in
  /// most historical astronomy. (Julian 1582-10-04 is followed by Gregorian
  /// 1582-10-15; the dates in between do not exist.)
  static const Calendar standard = Calendar(0);

  /// Proleptic Gregorian calendar for all dates (ISO 8601 style).
  static const Calendar gregorian = Calendar(1);

  /// Proleptic Julian calendar for all dates.
  static const Calendar julian = Calendar(2);

  /// All of them.
  static const List<Calendar> values = [standard, gregorian, julian];
}

/// Where a Delta T value comes from.
extension type const DeltaTSource(int code) {
  /// Interpolated from IERS measurements (1962 to the end of the bundled
  /// table).
  static const DeltaTSource measured = DeltaTSource(0);

  /// Espenak–Meeus / Morrison–Stephenson model of historical observations.
  static const DeltaTSource historicalModel = DeltaTSource(1);

  /// Extrapolation beyond the last measurement.
  static const DeltaTSource prediction = DeltaTSource(2);

  /// A fixed value, from fixed.
  static const DeltaTSource user = DeltaTSource(3);

  /// All of them.
  static const List<DeltaTSource> values = [
    measured,
    historicalModel,
    prediction,
    user,
  ];
}

/// Corrections.
extension type const Correction(int code) {
  /// Geometric: both bodies at the same instant. Same as state.
  static const Correction none = Correction(0);

  /// Astrometric: the target where it was when the light now arriving left it
  /// (light-time correction). Matches JPL/NAIF "LT".
  static const Correction lightTime = Correction(1);

  /// Apparent direction: light-time plus stellar aberration due to the
  /// observer's barycentric velocity (relativistic formula). Matches JPL/NAIF
  /// "LT+S" to within second-order aberration terms (< 1 mas). Gravitational
  /// light deflection is not applied.
  static const Correction lightTimeAberration = Correction(2);

  /// Apparent place: light-time, gravitational light deflection by the Sun,
  /// Jupiter and Saturn, then stellar aberration. This is what an (airless)
  /// telescope sees; JPL Horizons' "apparent" quantities use the same
  /// corrections.
  static const Correction apparent = Correction(3);

  /// All of them.
  static const List<Correction> values = [
    none,
    lightTime,
    lightTimeAberration,
    apparent,
  ];
}

/// Axes.
extension type const Frame(int code) {
  /// ICRF axes (the frame of the JPL ephemerides; for geocentric vectors, the
  /// GCRS).
  static const Frame icrf = Frame(0);

  /// J2000 mean ecliptic and equinox (IAU 2006 obliquity, with frame bias).
  static const Frame eclipticJ2000 = Frame(1);

  /// Mean equator and mean equinox of date (IAU 2006 precession).
  static const Frame meanEquatorOfDate = Frame(2);

  /// True equator and true equinox of date (IAU 2006 precession, IAU 2000A_R06
  /// nutation): the frame of apparent right ascension and declination.
  static const Frame trueEquatorOfDate = Frame(3);

  /// Ecliptic of date, mean equinox of date (precession only).
  static const Frame meanEclipticOfDate = Frame(4);

  /// Ecliptic of date, true equinox of date (precession and nutation in
  /// longitude): the frame of apparent ("tropical") ecliptic longitude.
  static const Frame trueEclipticOfDate = Frame(5);

  /// All of them.
  static const List<Frame> values = [
    icrf,
    eclipticJ2000,
    meanEquatorOfDate,
    trueEquatorOfDate,
    meanEclipticOfDate,
    trueEclipticOfDate,
  ];
}

/// Rising, setting and transits.
extension type const RiseSetKind(int code) {
  /// Rising (or start of morning twilight).
  static const RiseSetKind rise = RiseSetKind(0);

  /// Setting (or end of evening twilight).
  static const RiseSetKind set = RiseSetKind(1);

  /// Upper transit (culmination on the meridian).
  static const RiseSetKind upperTransit = RiseSetKind(2);

  /// Lower transit.
  static const RiseSetKind lowerTransit = RiseSetKind(3);

  /// All of them.
  static const List<RiseSetKind> values = [
    rise,
    set,
    upperTransit,
    lowerTransit,
  ];
}

/// Which edge of the disc.
extension type const Limb(int code) {
  /// Top edge (the usual almanac sunrise and moonrise).
  static const Limb upper = Limb(0);

  /// Centre of the disc (used by some Hindu almanacs).
  static const Limb center = Limb(1);

  /// Bottom edge.
  static const Limb lower = Limb(2);

  /// All of them.
  static const List<Limb> values = [upper, center, lower];
}

/// Refraction.
extension type const Refraction(int code) {
  /// The almanac convention: 34 arcminutes at the horizon.
  static const Refraction standard = Refraction(0);

  /// No refraction.
  static const Refraction none = Refraction(1);

  /// Bennett's formula, from the pressure and temperature given.
  static const Refraction bennett = Refraction(2);

  /// All of them.
  static const List<Refraction> values = [standard, none, bennett];
}

/// Twilight.
extension type const Twilight(int code) {
  /// Sun's centre 6° below the horizon.
  static const Twilight civil = Twilight(0);

  /// 12° below.
  static const Twilight nautical = Twilight(1);

  /// 18° below.
  static const Twilight astronomical = Twilight(2);

  /// All of them.
  static const List<Twilight> values = [civil, nautical, astronomical];
}

/// Moon phases.
extension type const MoonPhaseKind(int code) {
  /// Moon − Sun longitude = 0°.
  static const MoonPhaseKind newMoon = MoonPhaseKind(0);

  /// 90°.
  static const MoonPhaseKind firstQuarter = MoonPhaseKind(1);

  /// 180°.
  static const MoonPhaseKind fullMoon = MoonPhaseKind(2);

  /// 270°.
  static const MoonPhaseKind lastQuarter = MoonPhaseKind(3);

  /// All of them.
  static const List<MoonPhaseKind> values = [
    newMoon,
    firstQuarter,
    fullMoon,
    lastQuarter,
  ];
}

/// Seasons.
extension type const SeasonKind(int code) {
  /// 0°: March equinox.
  static const SeasonKind marchEquinox = SeasonKind(0);

  /// 90°: June solstice.
  static const SeasonKind juneSolstice = SeasonKind(1);

  /// 180°: September equinox.
  static const SeasonKind septemberEquinox = SeasonKind(2);

  /// 270°: December solstice.
  static const SeasonKind decemberSolstice = SeasonKind(3);

  /// All of them.
  static const List<SeasonKind> values = [
    marchEquinox,
    juneSolstice,
    septemberEquinox,
    decemberSolstice,
  ];
}

/// Kinds of eclipse.
extension type const EclipseKind(int code) {
  /// No eclipse at this moment.
  static const EclipseKind none = EclipseKind(0);

  /// Partial.
  static const EclipseKind partial = EclipseKind(1);

  /// Total.
  static const EclipseKind total = EclipseKind(2);

  /// Annular: a ring of Sun remains (solar only).
  static const EclipseKind annular = EclipseKind(3);

  /// Total along part of the path, annular at the ends (solar only).
  static const EclipseKind hybrid = EclipseKind(4);

  /// Only the penumbra touches the Moon (lunar only).
  static const EclipseKind penumbral = EclipseKind(5);

  /// All of them.
  static const List<EclipseKind> values = [
    none,
    partial,
    total,
    annular,
    hybrid,
    penumbral,
  ];
}

/// How the air enlarges the Earth's shadow.
extension type const ShadowRule(int code) {
  /// Earth's radius enlarged by 1/85 (Danjon 1951).
  static const ShadowRule danjon = ShadowRule(0);

  /// Shadow radii enlarged by 1/50 (Chauvenet 1891).
  static const ShadowRule chauvenet = ShadowRule(1);

  /// No enlargement (geometric shadow).
  static const ShadowRule none = ShadowRule(2);

  /// All of them.
  static const List<ShadowRule> values = [danjon, chauvenet, none];
}

/// First and last visibility.
extension type const HeliacalKind(int code) {
  /// First morning visibility (heliacal rising).
  static const HeliacalKind morningFirst = HeliacalKind(0);

  /// Last morning visibility (Mercury, Venus); acronychal rising for outer
  /// planets and stars (an evening event).
  static const HeliacalKind morningLast = HeliacalKind(1);

  /// First evening visibility (Mercury, Venus); cosmic setting for outer
  /// planets and stars (a morning event).
  static const HeliacalKind eveningFirst = HeliacalKind(2);

  /// Last evening visibility (heliacal setting).
  static const HeliacalKind eveningLast = HeliacalKind(3);

  /// All of them.
  static const List<HeliacalKind> values = [
    morningFirst,
    morningLast,
    eveningFirst,
    eveningLast,
  ];
}

/// When to look for the crescent Moon.
extension type const CrescentSession(int code) {
  /// After sunset.
  static const CrescentSession evening = CrescentSession(0);

  /// Before sunrise.
  static const CrescentSession morning = CrescentSession(1);

  /// All of them.
  static const List<CrescentSession> values = [evening, morning];
}

/// Where a star's position comes from.
extension type const StarCatalogue(int code) {
  /// Fifth Fundamental Catalogue (1988, 1991): about 0.2″ today.
  static const StarCatalogue fk5 = StarCatalogue(0);

  /// L. Boss, Preliminary General Catalogue (1910), for stars the FK5 leaves
  /// out: about 1″ today (a few double stars up to 4″), growing by 1″ to 2″
  /// per century. No parallax or radial velocity. Good for charts, not for
  /// occultations.
  static const StarCatalogue boss1910 = StarCatalogue(1);

  /// All of them.
  static const List<StarCatalogue> values = [fk5, boss1910];
}

String _text(Array<Uint8> bytes, int length) {
  final list = [for (var i = 0; i < length && bytes[i] != 0; i++) bytes[i]];
  return utf8.decode(list);
}

/// A date (Gregorian calendar, unless another one was asked for) and clock
/// time.
final class CivilTime {
  const CivilTime({
    required this.second,
    required this.year,
    required this.month,
    required this.day,
    required this.hour,
    required this.minute,
  });

  factory CivilTime.fromNative(NativeDateTime n) => CivilTime(
    second: n.second,
    year: n.year,
    month: n.month,
    day: n.day,
    hour: n.hour,
    minute: n.minute,
  );

  /// Seconds, 0 to below 60 (up to 61 in a leap second).
  final double second;

  /// Year (0 = 1 BC).
  final int year;

  /// Month, 1-12.
  final int month;

  /// Day, 1-31.
  final int day;

  /// Hour, 0-23.
  final int hour;

  /// Minute, 0-59.
  final int minute;
}

/// Delta T = TT - UT1.
final class DeltaT {
  const DeltaT({
    required this.seconds,
    required this.uncertaintyS,
    required this.source,
  });

  factory DeltaT.fromNative(NativeDeltaT n) => DeltaT(
    seconds: n.seconds,
    uncertaintyS: n.uncertaintyS,
    source: DeltaTSource(n.source),
  );

  /// Delta T, seconds.
  final double seconds;

  /// Its 1-sigma uncertainty, seconds.
  final double uncertaintyS;

  final DeltaTSource source;
}

/// The catalogue position and motion of a star.
final class Star {
  const Star({
    required this.raDeg,
    required this.decDeg,
    required this.epochJd,
    required this.pmRaMasYr,
    required this.pmDecMasYr,
    required this.parallaxMas,
    required this.radialVelocityKmS,
  });

  factory Star.fromNative(NativeStar n) => Star(
    raDeg: n.raDeg,
    decDeg: n.decDeg,
    epochJd: n.epochJd,
    pmRaMasYr: n.pmRaMasYr,
    pmDecMasYr: n.pmDecMasYr,
    parallaxMas: n.parallaxMas,
    radialVelocityKmS: n.radialVelocityKmS,
  );

  /// Right ascension at the epoch, degrees (ICRS).
  final double raDeg;

  /// Declination at the epoch, degrees (ICRS).
  final double decDeg;

  /// Epoch, Julian date (TT): 2451545.0 for J2000.
  final double epochJd;

  /// Proper motion in right ascension times cos(declination), mas a year.
  final double pmRaMasYr;

  /// Proper motion in declination, mas a year.
  final double pmDecMasYr;

  /// Parallax, mas (0: unknown).
  final double parallaxMas;

  /// Radial velocity, km/s (positive: going away).
  final double radialVelocityKmS;
}

/// A built-in star.
final class NamedStar {
  const NamedStar({
    required this.star,
    required this.magnitude,
    required this.catalogue,
    required this.name,
    required this.bayer,
  });

  factory NamedStar.fromNative(NativeNamedStar n) => NamedStar(
    star: Star.fromNative(n.star),
    magnitude: n.magnitude,
    catalogue: StarCatalogue(n.catalogue),
    name: _text(n.name, 32),
    bayer: _text(n.bayer, 16),
  );

  /// Position and motion.
  final Star star;

  /// V magnitude.
  final double magnitude;

  /// Where the position comes from: StarCatalogue
  final StarCatalogue catalogue;

  /// IAU name, zero-terminated; empty if none.
  final String name;

  /// Bayer, Flamsteed or other designation ("alpha Vir", "61 Cyg", "HD 2696"),
  /// zero-terminated; empty if none.
  final String bayer;
}

/// One of the 88 constellations.
final class Constellation {
  const Constellation({required this.name, required this.abbreviation});

  factory Constellation.fromNative(NativeConstellation n) => Constellation(
    name: _text(n.name, 24),
    abbreviation: _text(n.abbreviation, 8),
  );

  /// Latin name, e.g. "Ophiuchus"; UTF-8, zero-terminated.
  final String name;

  /// The IAU's abbreviation, e.g. "Oph"; zero-terminated.
  final String abbreviation;
}

/// Where a body is in the zodiac and how it moves.
final class Position {
  const Position({
    required this.longitudeDeg,
    required this.latitudeDeg,
    required this.distanceAu,
    required this.longitudeSpeedDegDay,
    required this.latitudeSpeedDegDay,
    required this.distanceSpeedAuDay,
    required this.rightAscensionDeg,
    required this.declinationDeg,
    required this.rightAscensionSpeedDegDay,
    required this.declinationSpeedDegDay,
    required this.isRetrograde,
  });

  factory Position.fromNative(NativePosition n) => Position(
    longitudeDeg: n.longitudeDeg,
    latitudeDeg: n.latitudeDeg,
    distanceAu: n.distanceAu,
    longitudeSpeedDegDay: n.longitudeSpeedDegDay,
    latitudeSpeedDegDay: n.latitudeSpeedDegDay,
    distanceSpeedAuDay: n.distanceSpeedAuDay,
    rightAscensionDeg: n.rightAscensionDeg,
    declinationDeg: n.declinationDeg,
    rightAscensionSpeedDegDay: n.rightAscensionSpeedDegDay,
    declinationSpeedDegDay: n.declinationSpeedDegDay,
    isRetrograde: n.isRetrograde != 0,
  );

  /// Apparent ecliptic longitude, degrees, 0 to 360, in the zodiac asked for.
  final double longitudeDeg;

  /// Apparent ecliptic latitude, degrees, north positive.
  final double latitudeDeg;

  /// Distance, AU (0 for points without one, such as the nodes).
  final double distanceAu;

  /// Change of longitude, degrees a day (negative: retrograde).
  final double longitudeSpeedDegDay;

  /// Change of latitude, degrees a day.
  final double latitudeSpeedDegDay;

  /// Change of distance, AU a day.
  final double distanceSpeedAuDay;

  /// Right ascension, degrees, 0 to 360 (equator of date, any zodiac).
  final double rightAscensionDeg;

  /// Declination, degrees, north positive.
  final double declinationDeg;

  /// Change of right ascension, degrees a day.
  final double rightAscensionSpeedDegDay;

  /// Change of declination, degrees a day.
  final double declinationSpeedDegDay;

  /// True if the longitude is decreasing, else false.
  final bool isRetrograde;
}

/// House cusps and angles, in the zodiac asked for.
final class Houses {
  const Houses({
    required this.cuspsDeg,
    required this.ascendantDeg,
    required this.mcDeg,
    required this.armcDeg,
    required this.vertexDeg,
    required this.eastPointDeg,
    required this.obliquityDeg,
  });

  factory Houses.fromNative(NativeHouses n) => Houses(
    cuspsDeg: [for (var i = 0; i < 12; i++) n.cuspsDeg[i]],
    ascendantDeg: n.ascendantDeg,
    mcDeg: n.mcDeg,
    armcDeg: n.armcDeg,
    vertexDeg: n.vertexDeg,
    eastPointDeg: n.eastPointDeg,
    obliquityDeg: n.obliquityDeg,
  );

  /// Starts of houses 1-12, degrees (the first is house 1).
  final List<double> cuspsDeg;

  /// Ascendant, degrees.
  final double ascendantDeg;

  /// Midheaven, degrees.
  final double mcDeg;

  /// Right ascension of the meridian (sidereal time), degrees.
  final double armcDeg;

  /// Vertex, degrees.
  final double vertexDeg;

  /// East point (equatorial ascendant), degrees.
  final double eastPointDeg;

  /// True obliquity of the ecliptic, degrees.
  final double obliquityDeg;
}

/// How fast cusps and angles move, degrees a day.
final class HouseSpeeds {
  const HouseSpeeds({
    required this.cuspsDegDay,
    required this.ascendantDegDay,
    required this.mcDegDay,
    required this.armcDegDay,
    required this.vertexDegDay,
    required this.eastPointDegDay,
  });

  factory HouseSpeeds.fromNative(NativeHouseSpeeds n) => HouseSpeeds(
    cuspsDegDay: [for (var i = 0; i < 12; i++) n.cuspsDegDay[i]],
    ascendantDegDay: n.ascendantDegDay,
    mcDegDay: n.mcDegDay,
    armcDegDay: n.armcDegDay,
    vertexDegDay: n.vertexDegDay,
    eastPointDegDay: n.eastPointDegDay,
  );

  /// Houses 1-12 (0 for whole signs, which jump).
  final List<double> cuspsDegDay;

  /// Ascendant.
  final double ascendantDegDay;

  /// Midheaven.
  final double mcDegDay;

  /// Sidereal time.
  final double armcDegDay;

  /// Vertex.
  final double vertexDegDay;

  /// East point.
  final double eastPointDegDay;
}

/// An ayanamsha at a moment.
final class AyanamshaValue {
  const AyanamshaValue({required this.meanDeg, required this.trueDeg});

  factory AyanamshaValue.fromNative(NativeAyanamshaValue n) =>
      AyanamshaValue(meanDeg: n.meanDeg, trueDeg: n.trueDeg);

  /// From the mean equinox of date, degrees.
  final double meanDeg;

  /// With nutation, degrees: the one subtracted from apparent longitudes.
  final double trueDeg;
}

/// Position and velocity, with the same direction in angles.
final class State {
  const State({
    required this.positionKm,
    required this.velocityKmS,
    required this.longitudeDeg,
    required this.latitudeDeg,
    required this.distanceAu,
  });

  factory State.fromNative(NativeState n) => State(
    positionKm: [for (var i = 0; i < 3; i++) n.positionKm[i]],
    velocityKmS: [for (var i = 0; i < 3; i++) n.velocityKmS[i]],
    longitudeDeg: n.longitudeDeg,
    latitudeDeg: n.latitudeDeg,
    distanceAu: n.distanceAu,
  );

  /// Position x, y, z, km.
  final List<double> positionKm;

  /// Velocity x, y, z, km/s.
  final List<double> velocityKmS;

  /// Longitude, or right ascension for equator axes, degrees, 0 to 360.
  final double longitudeDeg;

  /// Latitude, or declination for equator axes, degrees.
  final double latitudeDeg;

  /// Distance, AU.
  final double distanceAu;
}

/// Where a body is in the sky of a place.
final class Horizontal {
  const Horizontal({
    required this.altitudeDeg,
    required this.azimuthDeg,
    required this.hourAngleDeg,
    required this.distanceKm,
  });

  factory Horizontal.fromNative(NativeHorizontal n) => Horizontal(
    altitudeDeg: n.altitudeDeg,
    azimuthDeg: n.azimuthDeg,
    hourAngleDeg: n.hourAngleDeg,
    distanceKm: n.distanceKm,
  );

  /// Altitude without refraction, degrees.
  final double altitudeDeg;

  /// Azimuth from north through east, degrees, 0 to 360.
  final double azimuthDeg;

  /// Hour angle, degrees, -180 to 180 (negative: east of the meridian).
  final double hourAngleDeg;

  /// Distance from the place, km.
  final double distanceKm;
}

/// How a planet or the Moon looks.
final class Appearance {
  const Appearance({
    required this.phaseAngleDeg,
    required this.illuminatedFraction,
    required this.elongationDeg,
    required this.sunDistanceAu,
    required this.earthDistanceAu,
    required this.magnitude,
    required this.saturnGlobeMagnitude,
    required this.angularDiameterArcsec,
  });

  factory Appearance.fromNative(NativeAppearance n) => Appearance(
    phaseAngleDeg: n.phaseAngleDeg,
    illuminatedFraction: n.illuminatedFraction,
    elongationDeg: n.elongationDeg,
    sunDistanceAu: n.sunDistanceAu,
    earthDistanceAu: n.earthDistanceAu,
    magnitude: n.magnitude,
    saturnGlobeMagnitude: n.saturnGlobeMagnitude,
    angularDiameterArcsec: n.angularDiameterArcsec,
  );

  /// Angle Sun-body-Earth, degrees.
  final double phaseAngleDeg;

  /// Lit fraction of the disc, 0 to 1.
  final double illuminatedFraction;

  /// Angle from the Sun, degrees.
  final double elongationDeg;

  /// Distance from the Sun, AU.
  final double sunDistanceAu;

  /// Distance from the Earth, AU.
  final double earthDistanceAu;

  /// V magnitude; NaN if unknown.
  final double magnitude;

  /// Saturn's magnitude without its rings; NaN for other bodies.
  final double saturnGlobeMagnitude;

  /// Apparent diameter, arcseconds.
  final double angularDiameterArcsec;
}

/// When something happens.
final class EventTime {
  const EventTime({required this.time, required this.utUncertaintyS});

  factory EventTime.fromNative(NativeEventTime n) => EventTime(
    time: Time.fromNative(n.time),
    utUncertaintyS: n.utUncertaintyS,
  );

  /// The moment.
  final Time time;

  /// 1-sigma uncertainty on a civil clock, from Delta T, seconds.
  final double utUncertaintyS;
}

/// A body entering a sign or another equal division of the zodiac.
final class Ingress {
  const Ingress({
    required this.at,
    required this.division,
    required this.isDirect,
  });

  factory Ingress.fromNative(NativeIngress n) => Ingress(
    at: EventTime.fromNative(n.at),
    division: n.division,
    isDirect: n.isDirect != 0,
  );

  /// When.
  final EventTime at;

  /// The division entered, from 0 (for signs: 0 = Aries, 11 = Pisces).
  final int division;

  /// True moving forward, false moving back (retrograde).
  final bool isDirect;
}

/// A planet standing still before turning.
final class Station {
  const Station({
    required this.at,
    required this.longitudeDeg,
    required this.isTurningRetrograde,
  });

  factory Station.fromNative(NativeStation n) => Station(
    at: EventTime.fromNative(n.at),
    longitudeDeg: n.longitudeDeg,
    isTurningRetrograde: n.isTurningRetrograde != 0,
  );

  /// When.
  final EventTime at;

  /// Longitude then, degrees.
  final double longitudeDeg;

  /// True if it turns retrograde, false if it turns direct.
  final bool isTurningRetrograde;
}

/// Two bodies at one of the angles asked for.
final class Aspect {
  const Aspect({
    required this.at,
    required this.first,
    required this.second,
    required this.angleDeg,
  });

  factory Aspect.fromNative(NativeAspect n) => Aspect(
    at: EventTime.fromNative(n.at),
    first: Body(n.first),
    second: Body(n.second),
    angleDeg: n.angleDeg,
  );

  /// When.
  final EventTime at;

  /// The body that comes first in the list asked for.
  final Body first;

  /// The other body.
  final Body second;

  /// The angle between their longitudes, as asked for, degrees (0-180).
  final double angleDeg;
}

/// A phase of the Moon.
final class MoonPhase {
  const MoonPhase({required this.at, required this.phase});

  factory MoonPhase.fromNative(NativeMoonPhase n) =>
      MoonPhase(at: EventTime.fromNative(n.at), phase: MoonPhaseKind(n.phase));

  /// When.
  final EventTime at;

  final MoonPhaseKind phase;
}

/// An equinox or solstice.
final class Season {
  const Season({required this.at, required this.season});

  factory Season.fromNative(NativeSeason n) =>
      Season(at: EventTime.fromNative(n.at), season: SeasonKind(n.season));

  /// When.
  final EventTime at;

  final SeasonKind season;
}

/// A closest or farthest point.
final class DistanceExtreme {
  const DistanceExtreme({
    required this.at,
    required this.distanceKm,
    required this.isFarthest,
  });

  factory DistanceExtreme.fromNative(NativeDistanceExtreme n) =>
      DistanceExtreme(
        at: EventTime.fromNative(n.at),
        distanceKm: n.distanceKm,
        isFarthest: n.isFarthest != 0,
      );

  /// When.
  final EventTime at;

  /// Distance then, km.
  final double distanceKm;

  /// True for the farthest point (apogee, aphelion), false for the closest.
  final bool isFarthest;
}

/// A crossing of the ecliptic, or a greatest latitude.
final class LatitudeEvent {
  const LatitudeEvent({
    required this.at,
    required this.longitudeDeg,
    required this.latitudeDeg,
    required this.isNorth,
  });

  factory LatitudeEvent.fromNative(NativeLatitudeEvent n) => LatitudeEvent(
    at: EventTime.fromNative(n.at),
    longitudeDeg: n.longitudeDeg,
    latitudeDeg: n.latitudeDeg,
    isNorth: n.isNorth != 0,
  );

  /// When.
  final EventTime at;

  /// Tropical longitude then, degrees.
  final double longitudeDeg;

  /// Latitude then, degrees.
  final double latitudeDeg;

  /// True going north, or at the northernmost point; else false.
  final bool isNorth;
}

/// A rising, setting or transit.
final class RiseSetEvent {
  const RiseSetEvent({
    required this.time,
    required this.horizontal,
    required this.kind,
  });

  factory RiseSetEvent.fromNative(NativeRiseSetEvent n) => RiseSetEvent(
    time: Time.fromNative(n.time),
    horizontal: Horizontal.fromNative(n.horizontal),
    kind: RiseSetKind(n.kind),
  );

  /// When.
  final Time time;

  /// Where the body is then.
  final Horizontal horizontal;

  final RiseSetKind kind;
}

/// Begin and end of a phase of an eclipse.
final class EclipsePhase {
  const EclipsePhase({required this.begin, required this.end});

  factory EclipsePhase.fromNative(NativeEclipsePhase n) => EclipsePhase(
    begin: EventTime.fromNative(n.begin),
    end: EventTime.fromNative(n.end),
  );

  /// Begin.
  final EventTime begin;

  /// End.
  final EventTime end;
}

/// A solar eclipse, for the whole Earth.
final class SolarEclipse {
  const SolarEclipse({
    required this.greatest,
    required this.partial,
    required this.centralLine,
    required this.gamma,
    required this.magnitude,
    required this.kind,
    required this.saros,
    required this.isCentral,
  });

  factory SolarEclipse.fromNative(NativeSolarEclipse n) => SolarEclipse(
    greatest: EventTime.fromNative(n.greatest),
    partial: EclipsePhase.fromNative(n.partial),
    centralLine: n.hasCentralLine != 0
        ? EclipsePhase.fromNative(n.centralLine)
        : null,
    gamma: n.gamma,
    magnitude: n.magnitude,
    kind: EclipseKind(n.kind),
    saros: n.saros,
    isCentral: n.isCentral != 0,
  );

  /// Greatest eclipse.
  final EventTime greatest;

  /// Begin and end anywhere on Earth.
  final EclipsePhase partial;

  /// Begin and end of the central line; null if there is none.
  final EclipsePhase? centralLine;

  /// Distance of the shadow axis from the Earth's centre, Earth radii,
  /// positive north.
  final double gamma;

  /// Greatest magnitude.
  final double magnitude;

  final EclipseKind kind;

  /// Saros series.
  final int saros;

  /// True if the shadow axis meets the Earth.
  final bool isCentral;
}

/// A solar eclipse seen from one place.
final class LocalSolarEclipse {
  const LocalSolarEclipse({
    required this.maximum,
    required this.partial,
    required this.central,
    required this.magnitude,
    required this.obscuration,
    required this.sunAltitudeDeg,
    required this.kind,
    required this.saros,
  });

  factory LocalSolarEclipse.fromNative(NativeLocalSolarEclipse n) =>
      LocalSolarEclipse(
        maximum: EventTime.fromNative(n.maximum),
        partial: EclipsePhase.fromNative(n.partial),
        central: n.hasCentral != 0 ? EclipsePhase.fromNative(n.central) : null,
        magnitude: n.magnitude,
        obscuration: n.obscuration,
        sunAltitudeDeg: n.sunAltitudeDeg,
        kind: EclipseKind(n.kind),
        saros: n.saros,
      );

  /// Greatest eclipse here.
  final EventTime maximum;

  /// First and last contact.
  final EclipsePhase partial;

  /// Begin and end of totality or the ring; null if there is none.
  final EclipsePhase? central;

  /// Covered fraction of the Sun's diameter.
  final double magnitude;

  /// Covered fraction of the Sun's disc.
  final double obscuration;

  /// Sun's altitude at maximum, degrees (negative: below the horizon).
  final double sunAltitudeDeg;

  /// EclipseKind, as seen here.
  final EclipseKind kind;

  /// Saros series.
  final int saros;
}

/// What a solar eclipse looks like from a place at one moment.
final class SolarEclipseView {
  const SolarEclipseView({
    required this.magnitude,
    required this.obscuration,
    required this.diameterRatio,
    required this.separationDeg,
    required this.sunAltitudeDeg,
    required this.sunAzimuthDeg,
    required this.kind,
  });

  factory SolarEclipseView.fromNative(NativeSolarEclipseView n) =>
      SolarEclipseView(
        magnitude: n.magnitude,
        obscuration: n.obscuration,
        diameterRatio: n.diameterRatio,
        separationDeg: n.separationDeg,
        sunAltitudeDeg: n.sunAltitudeDeg,
        sunAzimuthDeg: n.sunAzimuthDeg,
        kind: EclipseKind(n.kind),
      );

  /// Covered fraction of the Sun's diameter.
  final double magnitude;

  /// Covered fraction of the Sun's disc.
  final double obscuration;

  /// Moon's apparent diameter divided by the Sun's.
  final double diameterRatio;

  /// Distance between the centres, degrees.
  final double separationDeg;

  /// Sun's altitude, degrees.
  final double sunAltitudeDeg;

  /// Sun's azimuth, degrees.
  final double sunAzimuthDeg;

  /// EclipseKind (EclipseKind.none if the Moon is off the Sun).
  final EclipseKind kind;
}

/// A point of the central line of a solar eclipse.
final class CentralPoint {
  const CentralPoint({
    required this.latitudeDeg,
    required this.longitudeDeg,
    required this.sunAltitudeDeg,
    required this.pathWidthKm,
    required this.isTotal,
  });

  factory CentralPoint.fromNative(NativeCentralPoint n) => CentralPoint(
    latitudeDeg: n.latitudeDeg,
    longitudeDeg: n.longitudeDeg,
    sunAltitudeDeg: n.sunAltitudeDeg,
    pathWidthKm: n.pathWidthKm,
    isTotal: n.isTotal != 0,
  );

  /// Latitude, degrees.
  final double latitudeDeg;

  /// Longitude, degrees, east positive.
  final double longitudeDeg;

  /// Sun's altitude there, degrees.
  final double sunAltitudeDeg;

  /// Width of the path there, km.
  final double pathWidthKm;

  /// True where total, false where annular.
  final bool isTotal;
}

/// A point of the northern or southern limit of an eclipse's path.
final class PathLimit {
  const PathLimit({
    required this.latitudeDeg,
    required this.longitudeDeg,
    required this.sunAltitudeDeg,
  });

  factory PathLimit.fromNative(NativePathLimit n) => PathLimit(
    latitudeDeg: n.latitudeDeg,
    longitudeDeg: n.longitudeDeg,
    sunAltitudeDeg: n.sunAltitudeDeg,
  );

  /// Latitude, degrees.
  final double latitudeDeg;

  /// Longitude, degrees, east positive.
  final double longitudeDeg;

  /// Sun's altitude there, degrees.
  final double sunAltitudeDeg;
}

/// The edges of the path of a total or annular eclipse at a moment.
final class PathLimits {
  const PathLimits({
    required this.north,
    required this.south,
    required this.isTotal,
  });

  factory PathLimits.fromNative(NativePathLimits n) => PathLimits(
    north: n.hasNorth != 0 ? PathLimit.fromNative(n.north) : null,
    south: n.hasSouth != 0 ? PathLimit.fromNative(n.south) : null,
    isTotal: n.isTotal != 0,
  );

  /// Northern limit, on the left of the shadow's motion; null if there is
  /// none.
  final PathLimit? north;

  /// Southern limit, on the right; null if there is none.
  final PathLimit? south;

  /// True where total, false where annular.
  final bool isTotal;
}

/// A lunar eclipse.
final class LunarEclipse {
  const LunarEclipse({
    required this.greatest,
    required this.penumbral,
    required this.partial,
    required this.total,
    required this.umbralMagnitude,
    required this.penumbralMagnitude,
    required this.kind,
    required this.saros,
  });

  factory LunarEclipse.fromNative(NativeLunarEclipse n) => LunarEclipse(
    greatest: EventTime.fromNative(n.greatest),
    penumbral: EclipsePhase.fromNative(n.penumbral),
    partial: n.hasPartial != 0 ? EclipsePhase.fromNative(n.partial) : null,
    total: n.hasTotal != 0 ? EclipsePhase.fromNative(n.total) : null,
    umbralMagnitude: n.umbralMagnitude,
    penumbralMagnitude: n.penumbralMagnitude,
    kind: EclipseKind(n.kind),
    saros: n.saros,
  );

  /// Greatest eclipse.
  final EventTime greatest;

  /// Penumbral phase (P1, P4).
  final EclipsePhase penumbral;

  /// Partial phase (U1, U4); null if there is none.
  final EclipsePhase? partial;

  /// Totality (U2, U3); null if there is none.
  final EclipsePhase? total;

  /// Fraction of the Moon's diameter in the umbra (negative: outside).
  final double umbralMagnitude;

  /// The same for the penumbra.
  final double penumbralMagnitude;

  final EclipseKind kind;

  /// Saros series.
  final int saros;
}

/// A lunar eclipse seen from one place.
final class LocalLunarEclipse {
  const LocalLunarEclipse({
    required this.eclipse,
    required this.moonAltitudeDeg,
    required this.moonrise,
    required this.moonset,
    required this.isVisible,
  });

  factory LocalLunarEclipse.fromNative(NativeLocalLunarEclipse n) =>
      LocalLunarEclipse(
        eclipse: LunarEclipse.fromNative(n.eclipse),
        moonAltitudeDeg: n.moonAltitudeDeg,
        moonrise: n.hasMoonrise != 0 ? Time.fromNative(n.moonrise) : null,
        moonset: n.hasMoonset != 0 ? Time.fromNative(n.moonset) : null,
        isVisible: n.isVisible != 0,
      );

  /// The eclipse; its times are the same everywhere.
  final LunarEclipse eclipse;

  /// Moon's altitude at greatest eclipse, degrees.
  final double moonAltitudeDeg;

  /// Moonrise during the eclipse; null if there is none.
  final Time? moonrise;

  /// Moonset during the eclipse; null if there is none.
  final Time? moonset;

  /// True if the Moon is up at some moment of the eclipse.
  final bool isVisible;
}

/// How deep the Moon is in the Earth's shadow at one moment.
final class LunarEclipseView {
  const LunarEclipseView({
    required this.umbralMagnitude,
    required this.penumbralMagnitude,
    required this.separationDeg,
    required this.kind,
  });

  factory LunarEclipseView.fromNative(NativeLunarEclipseView n) =>
      LunarEclipseView(
        umbralMagnitude: n.umbralMagnitude,
        penumbralMagnitude: n.penumbralMagnitude,
        separationDeg: n.separationDeg,
        kind: EclipseKind(n.kind),
      );

  /// Fraction of the Moon's diameter in the umbra (negative: outside).
  final double umbralMagnitude;

  /// The same for the penumbra.
  final double penumbralMagnitude;

  /// Distance from the centre of the shadow, degrees.
  final double separationDeg;

  final EclipseKind kind;
}

/// The Moon covering a planet or star, somewhere on Earth.
final class Occultation {
  const Occultation({required this.greatest, required this.gamma});

  factory Occultation.fromNative(NativeOccultation n) =>
      Occultation(greatest: EventTime.fromNative(n.greatest), gamma: n.gamma);

  /// The Moon closest to the target, from the Earth's centre.
  final EventTime greatest;

  /// Distance of the line from the Earth's centre, Earth radii: positive if it
  /// passes north, negative if south.
  final double gamma;
}

/// Mercury or Venus in front of the Sun.
final class Transit {
  const Transit({
    required this.greatest,
    required this.exterior,
    required this.interior,
    required this.separationArcsec,
    required this.separationSunRadii,
  });

  factory Transit.fromNative(NativeTransit n) => Transit(
    greatest: EventTime.fromNative(n.greatest),
    exterior: EclipsePhase.fromNative(n.exterior),
    interior: n.hasInterior != 0 ? EclipsePhase.fromNative(n.interior) : null,
    separationArcsec: n.separationArcsec,
    separationSunRadii: n.separationSunRadii,
  );

  /// The planet closest to the centre of the Sun.
  final EventTime greatest;

  /// From the first touch of the discs to the last (contacts I and IV).
  final EclipsePhase exterior;

  /// While the whole planet is in front of the Sun (contacts II and III); null
  /// if there is none.
  final EclipsePhase? interior;

  /// Least distance between the two centres, arcseconds.
  final double separationArcsec;

  /// The same in units of the Sun's semi-diameter.
  final double separationSunRadii;
}

/// Mercury or Venus in front of the Sun, seen from one place.
final class LocalTransit {
  const LocalTransit({
    required this.transit,
    required this.sunAltitudeBeginDeg,
    required this.sunAltitudeDeg,
    required this.sunAltitudeEndDeg,
    required this.isVisible,
  });

  factory LocalTransit.fromNative(NativeLocalTransit n) => LocalTransit(
    transit: Transit.fromNative(n.transit),
    sunAltitudeBeginDeg: n.sunAltitudeBeginDeg,
    sunAltitudeDeg: n.sunAltitudeDeg,
    sunAltitudeEndDeg: n.sunAltitudeEndDeg,
    isVisible: n.isVisible != 0,
  );

  /// Times and distance as seen from the place.
  final Transit transit;

  /// Sun's altitude at the first touch, degrees.
  final double sunAltitudeBeginDeg;

  /// Sun's altitude at the middle, degrees.
  final double sunAltitudeDeg;

  /// Sun's altitude at the last touch, degrees.
  final double sunAltitudeEndDeg;

  /// True if the Sun is up during some of it.
  final bool isVisible;
}

/// The Moon covering a planet or star, seen from one place.
final class LocalOccultation {
  const LocalOccultation({
    required this.maximum,
    required this.disappearance,
    required this.reappearance,
    required this.minSeparationMoonRadii,
    required this.moonAltitudeDeg,
    required this.sunAltitudeDeg,
    required this.isCentral,
  });

  factory LocalOccultation.fromNative(NativeLocalOccultation n) =>
      LocalOccultation(
        maximum: EventTime.fromNative(n.maximum),
        disappearance: n.hasDisappearance != 0
            ? EventTime.fromNative(n.disappearance)
            : null,
        reappearance: n.hasReappearance != 0
            ? EventTime.fromNative(n.reappearance)
            : null,
        minSeparationMoonRadii: n.minSeparationMoonRadii,
        moonAltitudeDeg: n.moonAltitudeDeg,
        sunAltitudeDeg: n.sunAltitudeDeg,
        isCentral: n.isCentral != 0,
      );

  /// Middle of the event.
  final EventTime maximum;

  /// Target disappears; null if there is none.
  final EventTime? disappearance;

  /// Target reappears; null if there is none.
  final EventTime? reappearance;

  /// Least distance from the Moon's centre, in Moon radii.
  final double minSeparationMoonRadii;

  /// Moon's altitude at the middle, degrees.
  final double moonAltitudeDeg;

  /// Sun's altitude at the middle, degrees.
  final double sunAltitudeDeg;

  /// True if the target is wholly covered.
  final bool isCentral;
}

/// First or last visibility of a planet or star.
final class HeliacalEvent {
  const HeliacalEvent({
    required this.at,
    required this.sunAltitudeDeg,
    required this.kind,
  });

  factory HeliacalEvent.fromNative(NativeHeliacalEvent n) => HeliacalEvent(
    at: EventTime.fromNative(n.at),
    sunAltitudeDeg: n.sunAltitudeDeg,
    kind: HeliacalKind(n.kind),
  );

  /// The body's rising or setting on that day.
  final EventTime at;

  /// Sun's altitude then, degrees.
  final double sunAltitudeDeg;

  final HeliacalKind kind;
}

/// Can the thin crescent Moon be seen? Yallop's method.
final class Crescent {
  const Crescent({
    required this.sunEvent,
    required this.moonEvent,
    required this.bestTime,
    required this.lagMinutes,
    required this.arclDeg,
    required this.arcvDeg,
    required this.dazDeg,
    required this.widthArcmin,
    required this.q,
    required this.category,
  });

  factory Crescent.fromNative(NativeCrescent n) => Crescent(
    sunEvent: Time.fromNative(n.sunEvent),
    moonEvent: Time.fromNative(n.moonEvent),
    bestTime: Time.fromNative(n.bestTime),
    lagMinutes: n.lagMinutes,
    arclDeg: n.arclDeg,
    arcvDeg: n.arcvDeg,
    dazDeg: n.dazDeg,
    widthArcmin: n.widthArcmin,
    q: n.q,
    category: n.category,
  );

  /// Sunset (evening) or sunrise (morning).
  final Time sunEvent;

  /// Moonset (evening) or moonrise (morning).
  final Time moonEvent;

  /// Best time to look.
  final Time bestTime;

  /// Time between the two, minutes.
  final double lagMinutes;

  /// Angle between Sun and Moon, degrees.
  final double arclDeg;

  /// Difference of altitude, degrees.
  final double arcvDeg;

  /// Difference of azimuth, degrees.
  final double dazDeg;

  /// Width of the crescent, arcminutes.
  final double widthArcmin;

  /// Yallop's q.
  final double q;

  /// Yallop's category, 0 = A (easily visible) to 5 = F (not visible).
  final int category;
}

/// Can the thin crescent Moon be seen? Odeh's method.
final class CrescentOdeh {
  const CrescentOdeh({
    required this.time,
    required this.arcvDeg,
    required this.dazDeg,
    required this.arclDeg,
    required this.widthArcmin,
    required this.v,
    required this.zone,
  });

  factory CrescentOdeh.fromNative(NativeCrescentOdeh n) => CrescentOdeh(
    time: Time.fromNative(n.time),
    arcvDeg: n.arcvDeg,
    dazDeg: n.dazDeg,
    arclDeg: n.arclDeg,
    widthArcmin: n.widthArcmin,
    v: n.v,
    zone: n.zone,
  );

  /// Best time to look.
  final Time time;

  /// Difference of altitude, degrees.
  final double arcvDeg;

  /// Difference of azimuth, degrees.
  final double dazDeg;

  /// Angle between Sun and Moon, degrees.
  final double arclDeg;

  /// Width of the crescent, arcminutes.
  final double widthArcmin;

  /// Odeh's V.
  final double v;

  /// Odeh's zone, 0 = A (visible to the naked eye) to 3 = D (not visible).
  final int zone;
}

/// Orbit of a body at a moment. Values without meaning for an open orbit are
/// NaN.
final class Orbit {
  const Orbit({
    required this.semiMajorAxisAu,
    required this.eccentricity,
    required this.inclinationDeg,
    required this.nodeDeg,
    required this.argPerihelionDeg,
    required this.perihelionLongitudeDeg,
    required this.meanAnomalyDeg,
    required this.trueAnomalyDeg,
    required this.meanLongitudeDeg,
    required this.meanMotionDegDay,
    required this.periodDays,
    required this.perihelionDistanceAu,
    required this.aphelionDistanceAu,
    required this.perihelionTimeJdTdb,
  });

  factory Orbit.fromNative(NativeOrbit n) => Orbit(
    semiMajorAxisAu: n.semiMajorAxisAu,
    eccentricity: n.eccentricity,
    inclinationDeg: n.inclinationDeg,
    nodeDeg: n.nodeDeg,
    argPerihelionDeg: n.argPerihelionDeg,
    perihelionLongitudeDeg: n.perihelionLongitudeDeg,
    meanAnomalyDeg: n.meanAnomalyDeg,
    trueAnomalyDeg: n.trueAnomalyDeg,
    meanLongitudeDeg: n.meanLongitudeDeg,
    meanMotionDegDay: n.meanMotionDegDay,
    periodDays: n.periodDays,
    perihelionDistanceAu: n.perihelionDistanceAu,
    aphelionDistanceAu: n.aphelionDistanceAu,
    perihelionTimeJdTdb: n.perihelionTimeJdTdb,
  );

  /// Semi-major axis, AU.
  final double semiMajorAxisAu;

  /// Eccentricity.
  final double eccentricity;

  /// Inclination, degrees.
  final double inclinationDeg;

  /// Longitude of the ascending node, degrees.
  final double nodeDeg;

  /// Argument of the perihelion, degrees.
  final double argPerihelionDeg;

  /// Longitude of the perihelion, degrees.
  final double perihelionLongitudeDeg;

  /// Mean anomaly, degrees.
  final double meanAnomalyDeg;

  /// True anomaly, degrees.
  final double trueAnomalyDeg;

  /// Mean longitude, degrees.
  final double meanLongitudeDeg;

  /// Mean motion, degrees a day.
  final double meanMotionDegDay;

  /// Period, days.
  final double periodDays;

  /// Closest distance, AU.
  final double perihelionDistanceAu;

  /// Farthest distance, AU.
  final double aphelionDistanceAu;

  /// Perihelion passage, Julian date (TDB).
  final double perihelionTimeJdTdb;
}
