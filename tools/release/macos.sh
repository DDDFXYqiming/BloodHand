#!/usr/bin/env bash
set -euo pipefail
version=$1
stage=$2
out=$3
base="$RUNNER_TEMP/macos"
app="$base/BloodHand.app"
mac="$app/Contents/MacOS"
runtime="$app/Contents/Resources/runtime"
mkdir -p "$mac" "$runtime"
cp -R "$stage/." "$runtime/"
cp tools/release/BloodHand.icns "$app/Contents/Resources/"
blood build bloodhand.launcher.main --frozen --release --opt 3 --lto thin -o "$mac/LaunchBloodHand"
cat > "$app/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>io.github.DDDFXYqiming.BloodHand</string>
<key>CFBundleName</key><string>BloodHand</string>
<key>CFBundleIconFile</key><string>BloodHand.icns</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleExecutable</key><string>LaunchBloodHand</string>
<key>CFBundleVersion</key><string>$version</string>
<key>CFBundleShortVersionString</key><string>$version</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
</dict></plist>
PLIST
plutil -lint "$app/Contents/Info.plist"
codesign --force --sign - "$app"
codesign --verify --strict --verbose "$app"
ditto -c -k --keepParent "$app" "$out/BloodHand-macOS-arm64-$version.zip"
ln -s /Applications "$base/Applications"
hdiutil create -volname BloodHand -srcfolder "$base" -format UDZO "$out/BloodHand-macOS-arm64-$version.dmg"
hdiutil verify "$out/BloodHand-macOS-arm64-$version.dmg"
ditto -x -k "$out/BloodHand-macOS-arm64-$version.zip" "$RUNNER_TEMP/check-app"
copy="$RUNNER_TEMP/check-app/BloodHand.app"
codesign --verify --strict --verbose "$copy"
cd "$copy/Contents/Resources/runtime"
shasum -a 256 -c SHA256SUMS
test "$(./bloodhand --version)" = "bloodhand $version"
probe_dir=$(mktemp -d /tmp/bh.XXXXXXXX)
trap 'rm -rf -- "$probe_dir"' EXIT
TMPDIR="$probe_dir" "$copy/Contents/MacOS/LaunchBloodHand" --probe
./bloodhand web --stop
