<p align="center">
  <img src="aset/logo.png" width="380" alt="Ludo Nusantara">
</p>
<p align="center">
  <img alt="Versi 1.0.0" src="https://img.shields.io/badge/versi-1.0.0-164995">
  <img alt="Android 7.0 ke atas" src="https://img.shields.io/badge/Android-7.0%2B-16734b">
  <img alt="Godot 4.5.1" src="https://img.shields.io/badge/Godot-4.5.1-375880">
  <img alt="Luring" src="https://img.shields.io/badge/main-luring-bc6507">
</p>

<p align="center"><strong>Balapan pulang di tepi danau, ditemani cahaya senja.</strong><br>
Mainkan Ludo bersama teman di satu perangkat atau tantang komputer tanpa koneksi internet.</p>

<p align="center"><a href="https://github.com/hairift/Ludo-Nusantara/releases/latest/download/Ludo-Nusantara-1.0.0.apk"><strong>Unduh APK Android v1.0.0</strong></a> · <a href="https://github.com/hairift/Ludo-Nusantara/releases">Catatan rilis</a> · <a href="dokumen/PENGEMBANGAN.md">Panduan pengembangan</a></p>

**© 2026 Muhammad Arif Triyana.** Ludo Nusantara boleh dimainkan gratis untuk penggunaan pribadi. Penjualan dan penjualan kembali memerlukan pembelian lisensi komersial serta izin tertulis dari pemilik terlebih dahulu. [Baca lisensi](LICENSE.md) · [Hubungi pemilik](https://github.com/hairift/Ludo-Nusantara/issues/new?title=Permohonan%20lisensi%20komersial)

## Memulai permainan

1. Pilih **Mulai Bermain** lalu **Lawan Komputer** atau **Satu Perangkat**.
2. Tentukan 2–4 pemain, nama dan warna awal. Gunakan **Kilat** untuk dua pion per orang atau **Klasik** untuk empat pion.
3. Tekan **Lempar Dadu**. Angka enam mengeluarkan pion. Ketuk pion yang bercahaya atau pilih nomor pion di bawah papan.
4. Hindari tangkapan dengan berhenti di petak bintang. Dapatkan lemparan tambahan dengan angka enam, menangkap lawan atau mencapai tengah. Enam ketiga berturut-turut mengakhiri giliran.
5. Capai tengah dengan angka tepat. Pemain pertama yang membawa semua pion ke tengah menang.

## Pratinjau ponsel

Tangkapan layar berasal dari game yang berjalan di Godot. Posisi pion dan nama pemain disiapkan untuk memperlihatkan tiap keadaan.

| Beranda | Pilih mode | Lawan komputer |
| :---: | :---: | :---: |
| ![Beranda](dokumen/beranda.png) | ![Mode](dokumen/mode.png) | ![Bot](dokumen/pemain.png) |
| **Empat pemain** | **Papan awal** | **Memilih langkah** |
| ![Nama dan warna](dokumen/empat.png) | ![Posisi awal](dokumen/papan.png) | ![Langkah sah](dokumen/langkah.png) |
| **Jeda** | **Pengaturan** | **Koleksi** |
| ![Jeda](dokumen/jeda.png) | ![Pengaturan](dokumen/opsi.png) | ![Koleksi](dokumen/koleksi.png) |
| **Panduan** | **Statistik lokal** | **Hasil pertandingan** |
| ![Panduan](dokumen/aturan.png) | ![Statistik](dokumen/rekor.png) | ![Hasil](dokumen/hasil.png) |

## Pratinjau tablet

| Beranda | Permainan |
| :---: | :---: |
| ![Beranda tablet](dokumen/tablet-beranda.png) | ![Papan tablet](dokumen/tablet-langkah.png) |

<details>
<summary>Lihat layar tablet lainnya</summary>

| Mode | Bot | Empat pemain |
| --- | --- | --- |
| ![Mode](dokumen/tablet-mode.png) | ![Bot](dokumen/tablet-pemain.png) | ![Empat pemain](dokumen/tablet-empat.png) |
| ![Papan](dokumen/tablet-papan.png) | ![Jeda](dokumen/tablet-jeda.png) | ![Pengaturan](dokumen/tablet-opsi.png) |
| ![Koleksi](dokumen/tablet-koleksi.png) | ![Panduan](dokumen/tablet-aturan.png) | ![Statistik](dokumen/tablet-rekor.png) |
| ![Hasil](dokumen/tablet-hasil.png) | | |

</details>

## Fitur luring

- **Dua tingkat bot.** Bot santai memilih secara acak. Bot cermat memprioritaskan peluang finis dan tangkapan.
- **Simpan otomatis.** Keluar ke menu lalu pilih Lanjutkan untuk memulihkan pertandingan terakhir, termasuk dadu yang sudah dilempar.
- **Peringkat perangkat.** Kemenangan, jumlah pertandingan dan tangkapan dihitung menurut nama pemain manusia. Riwayat memuat sepuluh pemenang terakhir.
- **Koleksi bebas pakai.** Pilih pion polos, raja atau bintang serta tiga nuansa warna papan.
- **Kontrol.** Atur musik, efek suara, getaran, animasi langkah dan pemilihan otomatis saat hanya ada satu langkah sah.
- **Privasi.** Tidak perlu akun. Nama dan progres disimpan di perangkat. APK hanya meminta izin getaran.

## Pemasangan Android

Unduh berkas APK dari halaman rilis, buka melalui pengelola berkas dan ikuti petunjuk pemasangan Android. Jika diminta, izinkan pemasangan untuk aplikasi yang digunakan membuka APK. Izin itu dapat dicabut setelah selesai.

| Komponen | Dukungan |
| --- | --- |
| Sistem | Android 7.0 atau lebih baru, minimum API 24, target API 35 |
| Prosesor | arm64-v8a, armeabi-v7a, x86, x86_64 |
| Grafis | OpenGL ES 3.0, perender kompatibilitas Godot |
| Tampilan | Potret, tata letak responsif dan menu bergulir |
| Identitas aplikasi | `id.hairift.ludonusantara` |

Konfigurasi perangkat, ruang penyimpanan dan kebijakan pemasangan dapat memengaruhi kompatibilitas. Bila pemasangan gagal, cocokkan SHA-256 dengan berkas di rilis dan periksa apakah versi terdahulu menggunakan tanda tangan yang berbeda. Menghapus aplikasi dapat menghilangkan progres.

## Proyek

- [Rencana dan arahan ilustrasi](dokumen/RANCANGAN.md)
- [Arsitektur, pengujian dan ekspor APK](dokumen/PENGEMBANGAN.md)
- [Kredit musik, efek, huruf dan lisensi](dokumen/KREDIT.md)

Musik **Carefree** oleh [Kevin MacLeod](https://www.incompetech.com/music/royalty-free/index.html?isrc=USUAN1400037) dilisensikan dengan [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Efek suara Kenney menggunakan CC0.

## Hasil pengujian v1.0.0

Sebanyak 240 simulasi pertandingan selesai dengan pemenang. Pemeriksaan alur mencakup gerakan pion, pemulihan dari penyimpanan, finis dan statistik. APK lulus verifikasi tanda tangan v2 dan v3 serta pemeriksaan penyelarasan 16 KB.

Pemasangan, pembaruan, pemulihan pertandingan dan gulir sentuh diuji di emulator Android 12 x86_64 dengan GPU komputer. Perender perangkat lunak SwiftShader pada emulator tersebut menampilkan layar hitam karena keterbatasan shader. Emulator Android 16 gagal menyelesaikan proses awal sistem. Ponsel ARM dan tablet fisik belum diuji.

| Simpanan sesudah pembaruan | Panduan setelah digulir | Pertandingan melawan bot |
| --- | --- | --- |
| ![Beranda Android](dokumen/android-beranda.png) | ![Gulir Android](dokumen/android-panduan.png) | ![Papan Android](dokumen/android-laga.png) |
