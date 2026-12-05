#!/usr/bin/env bash
# Builds MarmotFlutterRust.xcframework, the binary target of the Swift packages in
# ios/marmot_flutter and macos/marmot_flutter. Each slice is a dynamic marmot_flutter.framework,
# the path flutter_rust_bridge's loader opens.
#   tool/xcframework.sh [--dylibs DIR] TARGET...
# TARGET: aarch64-apple-ios, aarch64-apple-ios-sim, x86_64-apple-ios, aarch64-apple-darwin, x86_64-apple-darwin.
# Without --dylibs it runs a debug `cargo build` per target (needs ODIN). With --dylibs it takes
# DIR/<target>/libmarmot_flutter.dylib (release builds from Precompile) and strips local symbols.
# Writes build/spm/MarmotFlutterRust.xcframework(.zip), copies the xcframework into both package
# directories (where it wins over the stamped URL) and prints the zip's checksum.
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
die() { echo "xcframework: $*" >&2; exit 1; }

dylibs=
if [ "${1:-}" = --dylibs ]; then dylibs=$(cd "${2:?--dylibs needs a directory}" && pwd); shift 2; fi
[ $# -gt 0 ] || die "usage: tool/xcframework.sh [--dylibs DIR] TARGET..."

version=$(sed -n 's/^version: *//p' pubspec.yaml)
export IPHONEOS_DEPLOYMENT_TARGET=18.0 MACOSX_DEPLOYMENT_TARGET=15.0
out=$root/build/spm
work=$out/work
rm -rf "$out" && mkdir -p "$work"

ios=() sim=() mac=()
for t in "$@"; do
  case $t in
    aarch64-apple-ios) ios+=("$t") ;;
    aarch64-apple-ios-sim | x86_64-apple-ios) sim+=("$t") ;;
    aarch64-apple-darwin | x86_64-apple-darwin) mac+=("$t") ;;
    *) die "unknown target $t" ;;
  esac
done

dylib() { # dylib <target>: puts the library at $work/<target>.dylib
  if [ -n "$dylibs" ]; then
    local f=$dylibs/$1/libmarmot_flutter.dylib
    [ -f "$f" ] || die "missing $f"
    cp "$f" "$work/$1.dylib"
    strip -x "$work/$1.dylib" # local symbols only; the exported frbgen_* stay
  else
    [ -n "${ODIN:-}" ] || die "needs ODIN=/path/to/odin"
    # from rust/, so rust-toolchain.toml picks the toolchain
    (cd rust && rustup target add "$1" >&2 && cargo build --target "$1")
    cp "rust/target/$1/debug/libmarmot_flutter.dylib" "$work/$1.dylib"
  fi
}

plist() { # plist <file> [MinimumOSVersion]
  cat > "$1" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>CFBundleExecutable</key><string>marmot_flutter</string>
	<key>CFBundleIdentifier</key><string>com.codeswot.marmot-flutter.rust</string>
	<key>CFBundleName</key><string>marmot_flutter</string>
	<key>CFBundlePackageType</key><string>FMWK</string>
	<key>CFBundleShortVersionString</key><string>$version</string>
	<key>CFBundleVersion</key><string>$version</string>${2:+
	<key>MinimumOSVersion</key><string>$2</string>}
</dict>
</plist>
PLIST
}

frameworks=()
group() { # group <name> <ios|macos> <target>...
  local name=$1 kind=$2; shift 2
  [ $# -gt 0 ] || return 0
  local libs=() t
  for t in "$@"; do dylib "$t"; libs+=("$work/$t.dylib"); done
  local fw=$work/$name/marmot_flutter.framework bin id
  if [ "$kind" = macos ]; then
    mkdir -p "$fw/Versions/A/Resources"
    bin=$fw/Versions/A/marmot_flutter id=@rpath/marmot_flutter.framework/Versions/A/marmot_flutter
    plist "$fw/Versions/A/Resources/Info.plist"
    ln -s A "$fw/Versions/Current"
    ln -s Versions/Current/marmot_flutter "$fw/marmot_flutter"
    ln -s Versions/Current/Resources "$fw/Resources"
  else
    mkdir -p "$fw"
    bin=$fw/marmot_flutter id=@rpath/marmot_flutter.framework/marmot_flutter
    plist "$fw/Info.plist" 18.0
  fi
  lipo -create "${libs[@]}" -output "$bin"
  install_name_tool -id "$id" "$bin"
  codesign --force --sign - "$bin" # install_name_tool voids the signature; arm64 needs one
  frameworks+=(-framework "$fw")
}
group ios ios ${ios[@]+"${ios[@]}"}
group ios-simulator ios ${sim[@]+"${sim[@]}"}
group macos macos ${mac[@]+"${mac[@]}"}

xcf=$out/MarmotFlutterRust.xcframework
xcodebuild -create-xcframework "${frameworks[@]}" -output "$xcf" >/dev/null
(cd "$out" && ditto -c -k --keepParent MarmotFlutterRust.xcframework MarmotFlutterRust.xcframework.zip)
rm -rf "$work"
for p in ios macos; do
  rm -rf "$p/marmot_flutter/MarmotFlutterRust.xcframework"
  ditto "$xcf" "$p/marmot_flutter/MarmotFlutterRust.xcframework"
done
echo "$xcf.zip"
swift package compute-checksum "$xcf.zip"
