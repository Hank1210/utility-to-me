#!/bin/zsh
# Erzeugt build/Utility-to-me-<Version>-Community-macOS.zip und die zugehörige .sha256-Datei.
# Voraussetzungen: sauberes Arbeitsverzeichnis und grüne Tests. Die Archive werden nie committet.
set -euo pipefail
cd "$(dirname "$0")/.."
[[ -z "$(git status --porcelain)" ]] || { echo "Abbruch: Es gibt nicht committete Änderungen." >&2; exit 1; }
swift test
./build-app.sh
APP="build/Utility to me.app"
if LC_ALL=C grep -r -a -q -F "$HOME" "$APP"; then
    echo "Abbruch: Die App enthält Pfade aus $HOME." >&2
    exit 1
fi
VERSION="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$APP/Contents/Info.plist")"
ZIP="Utility-to-me-$VERSION-Community-macOS.zip"
rm -f "build/$ZIP" "build/$ZIP.sha256"
ditto -c -k --sequesterRsrc --keepParent "$APP" "build/$ZIP"
(cd build && shasum -a 256 "$ZIP" > "$ZIP.sha256")
cat "build/$ZIP.sha256"
