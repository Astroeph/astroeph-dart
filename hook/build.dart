import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';

/// Gives Dart and Flutter the compiled library for the system they build for.
void main(List<String> args) async {
  await build(args, (input, output) async {
    if (!input.config.buildCodeAssets) {
      return;
    }
    final code = input.config.code;
    final os = code.targetOS;
    // iOS devices and simulators may share a processor but not a library.
    final simulator =
        os == OS.iOS && code.iOS.targetSdk == IOSSdk.iPhoneSimulator;
    final system =
        '${os.name}${simulator ? '_simulator' : ''}-${code.targetArchitecture.name}';
    final file = input.packageRoot.resolve(
      'prebuilt/$system/${os.dylibFileName('astroeph')}',
    );
    if (!File.fromUri(file).existsSync()) {
      throw UnsupportedError('astroeph has no compiled library for $system');
    }
    output.dependencies.add(file);
    output.assets.code.add(
      CodeAsset(
        package: input.packageName,
        name: 'src/bindings.dart',
        linkMode: DynamicLoadingBundled(),
        file: file,
      ),
    );
  });
}
