#!/usr/bin/env bash
# Menyesuaikan proyek Android hasil `npx cap add android`.
set -euo pipefail
RES=android/app/src/main/res
MAN=android/app/src/main/AndroidManifest.xml
STY="$RES/values/styles.xml"
GR=android/app/build.gradle

# Landscape terkunci
if ! grep -q 'screenOrientation' "$MAN"; then
  sed -i 's#android:name="\.MainActivity"#android:name=".MainActivity"\n            android:screenOrientation="sensorLandscape"#' "$MAN"
fi

# Layar penuh
if ! grep -q 'windowFullscreen' "$STY"; then
  sed -i 's#<item name="windowNoTitle">true</item>#<item name="windowNoTitle">true</item>\n        <item name="android:windowFullscreen">true</item>#' "$STY"
fi

# Ikon dan splash hanya jika folder resources ada; kalau tidak, pakai default Capacitor
if [ -d resources/icon ]; then
  rm -rf "$RES"/mipmap-anydpi-v26
  for d in resources/icon/mipmap-*; do
    n=$(basename "$d"); mkdir -p "$RES/$n"; cp "$d"/*.png "$RES/$n/"
  done
fi

# Nomor versi otomatis
VC="${GITHUB_RUN_NUMBER:-1}"
sed -i "s/versionCode [0-9]*/versionCode $VC/; s/versionName \"[^\"]*\"/versionName \"7.0.$VC\"/" "$GR"
echo "Patch Android selesai (versionCode $VC)"
