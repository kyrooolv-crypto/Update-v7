# Kota Nusa v7.0 — bahan APK lewat GitHub

Isi paket: game (`www/index.html`), konfigurasi Capacitor, ikon, dan workflow GitHub Actions yang membangun APK otomatis.

## Cara memakai (sekali saja)
1. Buat repositori baru di GitHub (boleh Private), mis. `kota-nusa`.
2. Unggah seluruh isi folder ini ke repositori (Add file > Upload files). Pastikan folder `.github/workflows/build-apk.yml` ikut terunggah. Bila folder tersembunyi itu sulit diunggah dari HP: pilih Add file > Create new file, ketik nama `.github/workflows/build-apk.yml`, lalu tempel isi file `build-apk.yml` yang dikirim terpisah.
3. Buka tab **Actions**. Build jalan otomatis setelah unggah (atau tekan *Run workflow*). Lama ±6-10 menit pada build pertama.
4. Setelah hijau, buka run-nya, bagian **Artifacts**, unduh **KotaNusa-APK** (zip berisi `KotaNusa-v7.0.apk`).
5. Ekstrak, pindahkan ke HP, buka, izinkan "pasang dari sumber tak dikenal". Ini APK *debug*, jadi langsung bisa dipasang.

## Memperbarui game di kemudian hari
Ganti `www/index.html` dengan file game terbaru (ganti namanya menjadi `index.html`), commit. Build berjalan lagi dan `versionCode` naik otomatis, sehingga APK baru menimpa yang lama tanpa menghapus data (simpanan kota ikut aman).

## Yang diatur otomatis
- Landscape terkunci (sensor), layar penuh tanpa bilah status.
- Ikon dan splash bernuansa game (bukan logo Capacitor).
- Nama paket `com.kotanusa.game`. **Jangan diganti** bila ingin pembaruan menimpa APK lama.

## Catatan
- Font Inter/Plus Jakarta/Bungee dimuat dari Google Fonts: perlu internet agar tampil persis; tanpa internet game memakai font sistem.
- Bila build gagal karena unduhan Gradle (429/timeout), tekan *Re-run jobs*; workflow sudah mengulang 3x sendiri.
- APK debug tidak bisa diunggah ke Play Store. Untuk rilis Play Store perlu keystore dan APK/AAB release (bisa saya siapkan bila dibutuhkan).
