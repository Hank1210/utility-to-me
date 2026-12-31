#!/bin/zsh
# Baut „Utility to me.app“ (Apple Silicon, ad hoc signiert) nach build/, mit den Release-Apps aus Support/tools.txt darin.
# build ist ein Verweis auf build.noindex: Spotlight indiziert ihn nicht.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build.noindex/downloads
[[ -L build ]] || ln -s build.noindex build

APP="build/Utility to me.app"
swift build -c release --product UtilityToMeApp --arch arm64
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Helpers" "$APP/Contents/Resources/de.lproj" "$APP/Contents/Resources/en.lproj"
cp "$(swift build -c release --arch arm64 --show-bin-path)/UtilityToMeApp" "$APP/Contents/MacOS/"
# Debug-Informationen entfernen: Sie enthalten Pfade aus dem Benutzerordner.
strip -S "$APP/Contents/MacOS/UtilityToMeApp"
cp Support/UtilityToMe-Info.plist "$APP/Contents/Info.plist"
cp LICENSE "$APP/Contents/Resources/"

# Werkzeuge unverändert übernehmen: Ihre Signatur bleibt dieselbe wie im einzelnen Download.
grep -v '^#' Support/tools.txt | while IFS='|' read -r repo tag zip sha app id; do
    file="build.noindex/downloads/$zip"
    [[ -f "$file" ]] || curl -fL --silent --show-error -o "$file" "https://github.com/Hank1210/$repo/releases/download/$tag/$zip"
    echo "$sha  $file" | shasum -a 256 -c - || { echo "Abbruch: falsche Prüfsumme. $file löschen und neu bauen." >&2; exit 1; }
    ditto -x -k "$file" "$APP/Contents/Helpers"
    codesign --verify --strict "$APP/Contents/Helpers/$app"
    found="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$APP/Contents/Helpers/$app/Contents/Info.plist")"
    [[ "$found" == "$id" ]] || { echo "Abbruch: $app hat die Bundle-ID $found statt $id." >&2; exit 1; }
done

ICONSET="build.noindex/AppIcon.iconset"
rm -rf "$ICONSET"
mkdir -p "$ICONSET"
for px in 16 32 128 256 512; do
    sips -z $px $px Support/AppIcon-1024.png --out "$ICONSET/icon_${px}x${px}.png" >/dev/null
    sips -z $((px * 2)) $((px * 2)) Support/AppIcon-1024.png --out "$ICONSET/icon_${px}x${px}@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns"

xattr -cr "$APP"
# Ohne --deep: Die enthaltenen Apps behalten ihre eigene Signatur und ihre Berechtigungen.
codesign --force --sign - --entitlements Support/UtilityToMe.entitlements "$APP"
codesign --verify --deep --strict "$APP"
echo "Fertig: $PWD/$APP"
