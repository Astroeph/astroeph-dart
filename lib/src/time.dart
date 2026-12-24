import 'dart:ffi';

import 'package:ffi/ffi.dart' hide using;

import 'bindings.dart';
import 'native.dart';
import 'types.dart';

/// A moment. It never changes; methods return new ones.
final class Time {
  /// From the two parts of a Julian date in Terrestrial Time.
  const Time(this.jd1, this.jd2);

  factory Time.fromNative(NativeTime n) => Time(n.jd1, n.jd2);

  static Time _make(int Function(Arena arena, Pointer<NativeTime> out) run) =>
      using((arena) {
        final out = arena<NativeTime>();
        check(run(arena, out));
        return Time.fromNative(out.ref);
      });

  /// From a UTC date and time (Gregorian calendar, from 1961).
  factory Time.utc(
    int year, [
    int month = 1,
    int day = 1,
    int hour = 0,
    int minute = 0,
    double second = 0,
  ]) => _make(
    (_, out) => aeph_time_from_utc(year, month, day, hour, minute, second, out),
  );

  /// From a date (Gregorian calendar) and a local clock that is
  /// [utcOffsetHours] ahead of UTC: 5.75 for Nepal, -5 for New York in winter.
  /// Daylight saving time must be in the offset. Works for any year, so use it
  /// for birth times; but dates before 15 October 1582 are usually written in
  /// the Julian calendar: use [Time.calendar] for them.
  factory Time.local(
    int year,
    int month,
    int day,
    int hour,
    int minute,
    double second, {
    required double utcOffsetHours,
  }) => _make(
    (_, out) => aeph_time_from_local(
      year,
      month,
      day,
      hour,
      minute,
      second,
      utcOffsetHours,
      out,
    ),
  );

  /// From a date in another time scale or calendar, e.g. long ago.
  factory Time.calendar(
    int year, {
    int month = 1,
    int day = 1,
    int hour = 0,
    int minute = 0,
    double second = 0,
    TimeScale scale = TimeScale.ut1,
    Calendar calendar = Calendar.standard,
  }) => _make(
    (_, out) => aeph_time_from_calendar(
      scale.code,
      year,
      month,
      day,
      hour,
      minute,
      second,
      calendar.code,
      out,
    ),
  );

  /// From a Julian date; [fraction] is added, for full precision.
  factory Time.julianDate(
    double jd, {
    double fraction = 0,
    TimeScale scale = TimeScale.ut1,
  }) => _make((_, out) => aeph_time_from_jd(scale.code, jd, fraction, out));

  /// From a Dart [DateTime] in any zone.
  factory Time.fromDateTime(DateTime date) {
    final d = date.toUtc();
    final second = d.second + d.millisecond / 1e3 + d.microsecond / 1e6;
    return Time.local(
      d.year,
      d.month,
      d.day,
      d.hour,
      d.minute,
      second,
      utcOffsetHours: 0,
    );
  }

  /// Now, from the system clock.
  factory Time.now() => Time.fromDateTime(DateTime.now());

  /// Julian date of a midnight, Terrestrial Time.
  final double jd1;

  /// Fraction of the day to add, Terrestrial Time.
  final double jd2;

  /// For passing to the library.
  Pointer<NativeTime> toNative(Allocator allocator) {
    final p = allocator<NativeTime>();
    p.ref
      ..jd1 = jd1
      ..jd2 = jd2;
    return p;
  }

  CivilTime _civil(
    int Function(Pointer<NativeTime> time, Pointer<NativeDateTime> out) run,
  ) => using((arena) {
    final out = arena<NativeDateTime>();
    check(run(toNative(arena), out));
    return CivilTime.fromNative(out.ref);
  });

  /// The UTC date and time (Gregorian calendar, from 1961).
  CivilTime toUtc() => _civil(aeph_time_to_utc);

  /// The date (Gregorian calendar, in every year) and time on a clock
  /// [utcOffsetHours] ahead of UTC.
  CivilTime toLocal(double utcOffsetHours) =>
      _civil((t, out) => aeph_time_to_local(t, utcOffsetHours, out));

  /// The date in another time scale or calendar: the reverse of
  /// [Time.calendar].
  CivilTime toCalendar({
    TimeScale scale = TimeScale.ut1,
    Calendar calendar = Calendar.standard,
  }) => _civil(
    (t, out) => aeph_time_to_calendar(t, scale.code, calendar.code, out),
  );

  /// As a Dart [DateTime] in UTC, to the microsecond.
  DateTime toDateTime() {
    final d = toLocal(0);
    return DateTime.utc(
      d.year,
      d.month,
      d.day,
      d.hour,
      d.minute,
    ).add(Duration(microseconds: (d.second * 1e6).round()));
  }

  /// Julian date in a time scale.
  double toJulianDate([TimeScale scale = TimeScale.ut1]) => using((arena) {
    final (a, b) = (arena<Double>(), arena<Double>());
    check(aeph_time_to_jd(toNative(arena), scale.code, a, b));
    return a.value + b.value;
  });

  Time addSeconds(double seconds) => _make(
    (arena, out) => aeph_time_add_seconds(toNative(arena), seconds, out),
  );

  Time addDays(double days) => addSeconds(days * 86400);

  /// Days from [other] to this moment.
  double daysSince(Time other) => (jd1 - other.jd1) + (jd2 - other.jd2);

  @override
  bool operator ==(Object other) =>
      other is Time && other.jd1 == jd1 && other.jd2 == jd2;

  @override
  int get hashCode => Object.hash(jd1, jd2);

  @override
  String toString() => 'Time(JD ${jd1 + jd2} TT)';
}
