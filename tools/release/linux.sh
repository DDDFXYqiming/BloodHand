#!/usr/bin/env bash
set -euo pipefail
version=$1
stage=$2
out=$3
base="$RUNNER_TEMP/linux"
mkdir -p "$base/check"
tar -czf "$out/BloodHand-Linux-x64-$version.tar.gz" -C "$stage" .
tar -xzf "$out/BloodHand-Linux-x64-$version.tar.gz" -C "$base/check"
(cd "$base/check" && sha256sum -c SHA256SUMS && test "$(./bloodhand --version)" = "bloodhand $version")
ldd "$stage/bloodhand-desktop" | tee "$base/libraries"
if grep -q 'not found' "$base/libraries"; then exit 1; fi
root="$base/payload/usr"
mkdir -p "$root/lib/bloodhand" "$root/bin" "$root/share/applications" "$root/share/icons/hicolor/scalable/apps"
cp -a "$stage/." "$root/lib/bloodhand/"
ln -s ../lib/bloodhand/bloodhand "$root/bin/bloodhand"
cp assets/mark.svg "$root/share/icons/hicolor/scalable/apps/bloodhand.svg"
cat > "$root/share/applications/bloodhand.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=BloodHand
Comment=Run BloodHand in a dedicated browser window
Exec=bloodhand desktop
Icon=bloodhand
Terminal=false
Categories=Development;
DESKTOP
desktop-file-validate "$root/share/applications/bloodhand.desktop"
cp -a "$base/payload" "$base/deb"
mkdir "$base/deb/DEBIAN"
cat > "$base/deb/DEBIAN/control" <<DEB
Package: bloodhand
Version: $version
Architecture: amd64
Maintainer: BloodHand contributors
Depends: bash, git, libc6 (>= 2.39), libxcb1, libxcb-randr0, libwayland-client0, libxkbcommon0, libharfbuzz0b, libfontconfig1, libfreetype6, libdbus-1-3
Homepage: https://github.com/DDDFXYqiming/BloodHand
Description: BloodHand CLI, web and desktop agent harness
 The desktop entry opens a dedicated Chromium browser window.
DEB
deb="$out/bloodhand_${version}_amd64.deb"
dpkg-deb --root-owner-group --build "$base/deb" "$deb"
dpkg-deb -x "$deb" "$base/check-deb"
test "$("$base/check-deb/usr/bin/bloodhand" --version)" = "bloodhand $version"
cat > "$base/bloodhand.spec" <<SPEC
Name: bloodhand
Version: $version
Release: 1
Summary: BloodHand CLI, web and desktop agent harness
License: MIT
URL: https://github.com/DDDFXYqiming/BloodHand
Requires: bash, git
%global debug_package %{nil}
%global __os_install_post %{nil}
%description
Independent rewrite of FreeHand in Blood.
%install
mkdir -p "%{buildroot}"
cp -a "$root" "%{buildroot}/"
%files
/usr/bin/bloodhand
/usr/lib/bloodhand
/usr/share/applications/bloodhand.desktop
/usr/share/icons/hicolor/scalable/apps/bloodhand.svg
SPEC
rpmbuild --define "_topdir $base/rpm" -bb "$base/bloodhand.spec"
rpm="$out/bloodhand-$version-1.x86_64.rpm"
cp "$base/rpm/RPMS/x86_64/$(basename "$rpm")" "$rpm"
mkdir "$base/check-rpm"
(cd "$base/check-rpm" && rpm2cpio "$rpm" | cpio -idm && test "$(./usr/bin/bloodhand --version)" = "bloodhand $version")
cd "$base"
curl -fsSL --retry 3 --proto '=https' https://github.com/AppImage/appimagetool/releases/download/1.9.1/appimagetool-x86_64.AppImage -o tool
curl -fsSL --retry 3 --proto '=https' https://github.com/AppImage/type2-runtime/releases/download/continuous/runtime-x86_64 -o runtime
sha256sum -c <<'HASH'
ed4ce84f0d9caff66f50bcca6ff6f35aae54ce8135408b3fa33abfc3cb384eb0  tool
617aa77314d57c8b8e4fae9c3f0b35af7b30d5529cb69e98f64f92510ed98a46  runtime
HASH
chmod 755 tool
cp "$root/share/applications/bloodhand.desktop" payload/
cp "$root/share/icons/hicolor/scalable/apps/bloodhand.svg" payload/
cat > payload/AppRun <<'LAUNCH'
#!/bin/sh
set -eu
if [ "$#" = 0 ]; then set -- desktop; fi
exec "$(dirname "$0")/usr/lib/bloodhand/bloodhand" "$@"
LAUNCH
chmod 755 payload/AppRun
image="$out/BloodHand-$version-x86_64.AppImage"
ARCH=x86_64 ./tool --appimage-extract-and-run --runtime-file runtime payload "$image"
test "$("$image" --appimage-extract-and-run --version)" = "bloodhand $version"
"$base/check/bloodhand" desktop --probe
"$base/check/bloodhand" web --stop
