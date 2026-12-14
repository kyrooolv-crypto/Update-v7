#!/usr/bin/env bash
# Menyesuaikan proyek Android hasil `npx cap add android`: landscape, layar penuh, ikon, splash, versi.
set -euo pipefail
RES=android/app/src/main/res
MAN=android/app/src/main/AndroidManifest.xml

# 1) Kunci landscape (game memang dirancang landscape; di portrait hanya muncul overlay "putar HP")
if ! grep -q 'screenOrientation' "$MAN"; then
  sed -i 's#android:name="\.MainActivity"#android:name=".MainActivity"\n            android:screenOrientation="sensorLandscape"#' "$MAN"
fi

# 2) Layar penuh tanpa bilah status
STY="$RES/values/styles.xml"
if ! grep -q 'windowFullscreen' "$STY"; then
  sed -i 's#<item name="windowNoTitle">true</item>#<item name="windowNoTitle">true</item>\n        <item name="android:windowFullscreen">true</item>#' "$STY"
fi

# 3) Ikon: PNG lawas menggantikan ikon adaptif bawaan Capacitor
rm -rf "$RES"/mipmap-anydpi-v26
for d in resources/icon/mipmap-*; do
  n=$(basename "$d"); mkdir -p "$RES/$n"; cp "$d"/*.png "$RES/$n/"
done

# 4) Splash polos bernuansa game (bukan logo Capacitor)
find "$RES" -name 'splash.png' -exec cp resources/splash.png {} \;

# 5) Versi aplikasi
GR=android/app/build.gradle
VC="${GITHUB_RUN_NUMBER:-1}"
sed -i "s/versionCode [0-9]*/versionCode $VC/; s/versionName \"[^\"]*\"/versionName \"7.0.$VC\"/" "$GR"
echo "Patch Android selesai (versionCode $VC)"
