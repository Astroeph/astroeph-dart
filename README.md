# AstroEph for Dart and Flutter

[Guide with examples](https://astroeph.com/docs/dart) · [All docs](https://astroeph.com/docs) · [Accuracy](https://astroeph.com/accuracy) · [Hosted API](https://astroeph.com/api)

Positions of the Sun, Moon, planets and asteroids from NASA JPL data, houses,
ayanamshas, rising and setting, eclipses and more. Works offline: the data for
1850–2149 are built in. Native code for Android, iOS, macOS, Windows and Linux;
Flutter for the web is not supported yet.

```dart
import 'package:astroeph/astroeph.dart';

final eph = Engine.loadBuiltIn();
const place = Place(latitudeDeg: 27.7172, longitudeDeg: 85.324);
final t = Time.local(1990, 7, 4, 18, 45, 0, utcOffsetHours: 5.75);

final moon = eph.position(Body.moon, t, zodiac: Zodiac.sidereal(Ayanamsha.lahiri));
print('${moon.longitudeDeg} ${moon.isRetrograde}');

final houses = eph.houses(place, t, HouseSystem.placidus);
print('${houses.ascendantDeg} ${houses.cuspsDeg}');
```

A complete chart is in [`example/birth_chart.dart`](example/birth_chart.dart).

## Good to know

- Longitudes are tropical unless you give `zodiac`, and seen from the centre of
  the Earth unless you give `place`.
- For birth times use `Time.local` with the clock's offset from UTC, including
  daylight saving time. `Time.utc` starts in 1961.
- Dates before 15 October 1582 are usually written in the Julian calendar: use
  `Time.calendar` and `toCalendar` for them. All other functions mean the
  Gregorian calendar, in every year.
- Searches that find nothing return `null` or an empty list. Everything else
  that goes wrong throws an `AstroEphException` with a `code` (`ErrorCode`).
- Load one `Engine` and keep it. Each isolate loads its own.
- The first chart in a part of the data takes some milliseconds longer, because
  that part is unpacked then. `prepare` does it ahead of time (half a second for
  a century), in another isolate if the user interface must stay free:
  `await Isolate.run(() => Engine.loadBuiltIn().prepare(start, end));`. All
  engines of the app with the built-in data share what is unpacked.
- `allAspects` finds the aspects between several bodies at once, much faster than
  `aspects` pair by pair.
- `Engine.loadFile` and `Engine.loadBytes` open larger data files, e.g. a
  Flutter asset.

## Build

Needs Rust, and the `astroeph` and `astroeph-c` repositories beside this one.
`tool/build.sh` compiles the library for this computer into `prebuilt/`; give
it names such as `android-arm64` for others. Then `dart test`.

`prebuilt/` is not in git, but `.pubignore` lets `dart pub publish` include it.
Before publishing, start the CI run by hand and put the files of all its
`prebuilt-` artifacts there: `linux-x64`, `linux-arm64`, `windows-x64`,
`macos-arm64`, `macos-x64`, three for Android and three for iOS. Check the list
that `dart pub publish --dry-run` prints.

`lib/src/bindings.dart` and `lib/src/types.dart` are written by
`tools/update-wrappers.sh` of `astroeph-c`.

## Author and licence

Written by [Laxman Adhikari](https://github.com/prolaxu).

GNU AGPL v3, or a commercial licence for closed-source products:
[`COMMERCIAL.md`](COMMERCIAL.md). Keep [`NOTICE`](NOTICE) with your app.
