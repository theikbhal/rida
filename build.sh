#!/usr/bin/env bash
# Builds Rida.app, installs to /Applications, launches it.
set -euo pipefail
cd "$(dirname "$0")"

swift build -c release
BIN="$(swift build -c release --show-bin-path)"

rm -rf build
OUT="build/Rida.app"
mkdir -p "$OUT/Contents/MacOS" "$OUT/Contents/Resources"
cp "$BIN/Rida" "$OUT/Contents/MacOS/Rida"

swift tools/make_icon.swift build/AppIcon.iconset
iconutil -c icns build/AppIcon.iconset -o "$OUT/Contents/Resources/AppIcon.icns"

cat > "$OUT/Contents/Info.plist" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>Rida</string>
  <key>CFBundleDisplayName</key><string>Rida</string>
  <key>CFBundleIdentifier</key><string>com.rida.app</string>
  <key>CFBundleExecutable</key><string>Rida</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>CFBundleVersion</key><string>1</string>
  <key>LSMinimumSystemVersion</key><string>14.0</string>
  <key>LSApplicationCategoryType</key><string>public.app-category.lifestyle</string>
  <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PL

codesign --force --deep --sign - "$OUT"

rm -rf /Applications/Rida.app
ditto "$OUT" /Applications/Rida.app
echo "Installed: /Applications/Rida.app"
open /Applications/Rida.app
