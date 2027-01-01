#!/usr/bin/env bash
set -euo pipefail
version=${BLOODHAND_VERSION:-0.2.2}
if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then echo 'Expected a numeric BloodHand version.' >&2; exit 2; fi
case "$(uname -sm)" in
    'Linux x86_64') file="BloodHand-Linux-x64-$version.tar.gz"; platform=linux ;;
    'Darwin arm64') file="BloodHand-macOS-arm64-$version.zip"; platform=mac ;;
    *) echo 'Use a Linux x86_64 or macOS arm64 machine.' >&2; exit 2 ;;
esac
destination=${1:-"$HOME/.local/opt/bloodhand/$version"}
if [[ "$destination" != /* || -e "$destination" || -L "$destination" ]]; then
    echo 'Choose a new absolute installation path.' >&2
    exit 2
fi
umask 077
parent=$(dirname "$destination")
mkdir -p "$parent"
tmp=$(mktemp -d "$parent/.bloodhand.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
base="https://github.com/DDDFXYqiming/BloodHand/releases/download/v$version"
for name in "$file" SHA256SUMS-desktop.txt; do
    if [[ -n ${BLOODHAND_ARCHIVES:-} ]]; then
        cp "$BLOODHAND_ARCHIVES/$name" "$tmp/$name"
    else
        curl --fail --location --silent --show-error --retry 3 --proto '=https' "$base/$name" -o "$tmp/$name"
    fi
done
expected=$(awk -v name="$file" 'NF == 2 && ($2 == name || $2 == "*" name) {print $1}' "$tmp/SHA256SUMS-desktop.txt")
[[ $expected =~ ^[0-9a-f]{64}$ ]] || { echo 'Missing or ambiguous SHA-256 digest.' >&2; exit 1; }
if [[ $platform == linux ]]; then hash=$(sha256sum "$tmp/$file"); else hash=$(shasum -a 256 "$tmp/$file"); fi
[[ ${hash%% *} == "$expected" ]] || { echo 'SHA-256 mismatch.' >&2; exit 1; }
mkdir "$tmp/app"
if [[ $platform == linux ]]; then
    tar -xzf "$tmp/$file" -C "$tmp/app"
    cli=bloodhand
else
    ditto -x -k "$tmp/$file" "$tmp/app"
    cli=BloodHand.app/Contents/Resources/runtime/bloodhand
fi
actual=$(BLOODHAND_HOME="$tmp/check" BLOODHAND_ASSETS='' "$tmp/app/$cli" --version)
[[ $actual == "bloodhand $version" ]] || { echo 'Unexpected version.' >&2; exit 1; }
mv "$tmp/app" "$destination"
printf 'Installed BloodHand %s. Run %q or %q desktop.\n' "$version" "$destination/$cli" "$destination/$cli"
