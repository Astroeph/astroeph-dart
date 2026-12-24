#!/usr/bin/env bash
# Compiles the library into prebuilt/. Without arguments for this computer;
# otherwise for the systems named, e.g. android-arm64 android-arm android-x64.
# Needs ../astroeph and ../astroeph-c beside this folder; Android also needs
# ANDROID_NDK_HOME and the Rust targets.
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
cd "$here/../astroeph-c"
source tools/env.sh

host() {
  local os arch
  case $(uname -s) in Darwin) os=macos ;; Linux) os=linux ;; *) os=windows ;; esac
  case $(uname -m) in arm64 | aarch64) arch=arm64 ;; *) arch=x64 ;; esac
  echo "$os-$arch"
}

build() { # name, Rust target, file
  cargo build --release --target "$2"
  mkdir -p "$here/prebuilt/$1"
  cp "target/$2/release/$3" "$here/prebuilt/$1/$3"
  echo "prebuilt/$1/$3"
}

android() { # name, Rust target, prefix of the NDK compiler
  local tools=("$ANDROID_NDK_HOME"/toolchains/llvm/prebuilt/*/bin)
  local variable=CARGO_TARGET_$(echo "$2" | tr a-z- A-Z_)_LINKER
  export "$variable=${tools[0]}/${3}21-clang"
  # Android 15 uses memory pages of 16 KB.
  RUSTFLAGS="$RUSTFLAGS -C link-arg=-Wl,-z,max-page-size=16384" build "$1" "$2" libastroeph.so
}

for system in "${@:-$(host)}"; do
  case $system in
    linux-x64) build "$system" x86_64-unknown-linux-gnu libastroeph.so ;;
    linux-arm64) build "$system" aarch64-unknown-linux-gnu libastroeph.so ;;
    windows-x64) build "$system" x86_64-pc-windows-msvc astroeph.dll ;;
    macos-arm64) build "$system" aarch64-apple-darwin libastroeph.dylib ;;
    macos-x64) build "$system" x86_64-apple-darwin libastroeph.dylib ;;
    ios-arm64) build "$system" aarch64-apple-ios libastroeph.dylib ;;
    ios_simulator-arm64) build "$system" aarch64-apple-ios-sim libastroeph.dylib ;;
    ios_simulator-x64) build "$system" x86_64-apple-ios libastroeph.dylib ;;
    android-arm64) android "$system" aarch64-linux-android aarch64-linux-android ;;
    android-arm) android "$system" armv7-linux-androideabi armv7a-linux-androideabi ;;
    android-x64) android "$system" x86_64-linux-android x86_64-linux-android ;;
    *) echo "unknown system: $system" >&2; exit 1 ;;
  esac
done
