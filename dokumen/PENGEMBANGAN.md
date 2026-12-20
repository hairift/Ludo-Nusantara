# Panduan pengembangan

## Menyiapkan proyek

Gunakan Godot 4.5.1 edisi standar dan templat ekspor versi yang sama. Buka berkas `project.godot` dan tunggu impor awal. Tekan F5 untuk menjalankan permainan.

Bahasa proyek adalah GDScript. Nama kelas, variabel, fungsi buatan proyek dan komentar menggunakan bahasa Indonesia. Nama bawaan Godot, kunci konfigurasi mesin, nama pustaka dan teks lisensi asli dipertahankan agar tetap sesuai sumbernya.

## Susunan kelas

| Berkas | Tanggung jawab |
| --- | --- |
| [pertandingan.gd](../skrip/pertandingan.gd) | Aturan, perpindahan giliran, pilihan sah dan strategi komputer |
| [papan.gd](../skrip/papan.gd) | Geometri jalur, gambar pion, pilihan sentuh dan animasi langkah |
| [dadu.gd](../skrip/dadu.gd) | Menggambar titik sesuai nilai dadu |
| [arsip.gd](../skrip/arsip.gd) | Membaca dan menulis pertandingan, pilihan tampilan serta peringkat |
| [suara.gd](../skrip/suara.gd) | Pemutaran musik, efek dan getaran |
| [tampilan.gd](../skrip/tampilan.gd) | Komponen antarmuka, ukuran aman, pengguliran dan huruf |
| [utama.gd](../skrip/utama.gd) | Navigasi, interaksi pemain, penjadwalan bot dan hasil pertandingan |

Nilai posisi −1 menunjukkan rumah. Jarak 0 hingga 50 berada di jalur bersama. Setiap warna memiliki titik awal yang terpisah 13 petak. Jarak 51 hingga 55 merupakan jalur pribadi dan 56 berarti sudah tiba. Petak awal serta petak kedelapan sesudah tiap titik awal aman. Saat beberapa pion lawan berada di petak biasa yang sama, semuanya kembali ke rumah bila tertangkap.

Bot santai memilih langkah sah secara acak. Bot cermat memberi bobot pada finis, tangkapan, pion baru, kemajuan dan bintang. Semua pemain memakai undian dadu yang sama.

## Penyimpanan

Berkas `user://nusantara.cfg` berada di ruang penyimpanan aplikasi. Setiap lemparan dan langkah memperbarui satu permainan aktif. Menutup permainan saat pemilihan pion mempertahankan angka dadu. Hasil pertandingan menyimpan sepuluh juara terbaru serta akumulasi statistik setiap nama manusia. Dua orang yang memakai nama sama dalam pertandingan berbeda akan berbagi statistik. Menghapus data aplikasi dapat menghapus progres.

## Pemeriksaan

Jalankan dari akar repositori dengan perintah Godot yang sudah ada di PATH.

```sh
godot --headless --import
godot --headless -s uji/aturan.gd
godot --resolution 540x1080 --audio-driver Dummy -s uji/pratinjau.gd
godot --resolution 768x1024 --audio-driver Dummy -s uji/pratinjau.gd -- tablet-
```

Dua perintah terakhir memerlukan layar grafis dan menulis ulang gambar di folder dokumen. Skrip menyiapkan posisi contoh agar semua keadaan mudah ditinjau. Ukuran jendela bisa dibatasi sistem operasi.

## Ekspor Android

1. Pasang OpenJDK 17, SDK Android, Build Tools 35 dan Platform Tools. Isi lokasi Java dan Android di pengaturan editor Godot.
2. Pasang templat Android Godot 4.5.1. Buat direktori lokal `.kerja` untuk keluaran.
3. Atur variabel lingkungan `GODOT_ANDROID_KEYSTORE_RELEASE_PATH`, `GODOT_ANDROID_KEYSTORE_RELEASE_USER` dan `GODOT_ANDROID_KEYSTORE_RELEASE_PASSWORD` melalui penyimpanan rahasia lokal. Jangan simpan sandi atau kunci dalam Git.
4. Jalankan `godot --headless --export-release Android`. Periksa hasil dengan `apksigner verify --verbose` serta `zipalign -c -P 16 4` diikuti lokasi APK.
5. Untuk pembaruan, pertahankan identitas paket dan kunci tanda tangan. Naikkan kode versi serta perbarui nama versi dan nama berkas.

## Pemeriksaan perangkat

Uji mulai, kembali, gulir panduan, pemilihan pion, jeda dan pemulihan setelah menutup paksa. Coba pertandingan hingga selesai serta pastikan pengguna dapat mematikan suara dan getaran. Ulangi pada ponsel ARM dan tablet sebelum memperluas distribusi.

## Uji alur dengan penyimpanan terpisah

Skrip uji alur hanya berjalan jika lokasi data pengguna memuat nama folder uji-ludo. Jalankan contoh PowerShell ini dalam sesi terpisah agar perubahan lokasi data hanya berlaku untuk pengujian.

```powershell
$env:APPDATA = Join-Path $PWD ".kerja/uji-ludo"
New-Item -ItemType Directory -Force $env:APPDATA
godot --headless --audio-driver Dummy -s uji/alur.gd
```

Pemeriksaan ini menjalankan animasi langkah, memuat kembali berkas simpanan, menyelesaikan permainan dan membaca statistik pemenang.
