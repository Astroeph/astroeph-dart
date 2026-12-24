import 'dart:ffi';

import 'package:ffi/ffi.dart' hide using;
import 'package:ffi/ffi.dart' as ffi show using;

import 'bindings.dart';
import 'types.dart';

/// Every error of this package.
final class AstroEphException implements Exception {
  const AstroEphException(this.code, this.message);

  /// One of [ErrorCode].
  final int code;

  /// What went wrong, in English.
  final String message;

  @override
  String toString() => 'AstroEphException($code): $message';
}

/// Whether the compiled library belongs to these Dart files; an old build may
/// even lack the function.
bool belongs(int Function() interface) {
  try {
    return interface() == interfaceNumber;
  } on ArgumentError {
    return false;
  }
}

final _belongs = belongs(aeph_interface);

/// Runs [run] with memory that is released afterwards. Everything that calls
/// the library begins here, so this also checks the library, once.
T using<T>(T Function(Arena arena) run) => _belongs
    ? ffi.using(run)
    : throw StateError(
        'the compiled library does not belong to this version of astroeph: '
        'build it again with tool/build.sh, or get the package again',
      );

/// [value], if it fits into a number of the library.
int whole(int value, int error) => value == value.toSigned(32)
    ? value
    : throw AstroEphException(error, '$value is too large');

const _textSize = 512;

/// Throws unless [status] is 0.
void check(int status) {
  if (status == 0) {
    return;
  }
  throw using((arena) {
    final buffer = arena<Char>(_textSize);
    aeph_last_error(buffer, _textSize);
    return AstroEphException(status, buffer.cast<Utf8>().toDartString());
  });
}

/// As [check], but `false` if nothing was found.
bool found(int status) {
  if (status == ErrorCode.notFound) {
    return false;
  }
  check(status);
  return true;
}

/// The text a function writes into a buffer.
String readText(int Function(Pointer<Char> buffer, int capacity) run) =>
    using((arena) {
      final buffer = arena<Char>(_textSize);
      check(run(buffer, _textSize));
      return buffer.cast<Utf8>().toDartString();
    });

/// The number a function writes.
double readNumber(int Function(Arena arena, Pointer<Double> out) run) =>
    using((arena) {
      final out = arena<Double>();
      check(run(arena, out));
      return out.value;
    });

/// The list a function returns, read and released.
List<T> readList<N extends NativeType, T>(
  int Function(Arena arena, Pointer<Pointer<N>> out, Pointer<Size> count) run,
  T Function(Pointer<N> list, int index) read,
) => using((arena) {
  final out = arena<Pointer<Void>>().cast<Pointer<N>>();
  final count = arena<Size>();
  check(run(arena, out, count));
  final list = out.value;
  try {
    return [for (var i = 0; i < count.value; i++) read(list, i)];
  } finally {
    aeph_free(list.cast());
  }
});
