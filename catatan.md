# Catatan perubahan warna

Tanggal: 30 Desember 2026

## Asal proyek

Proyek asli aplikasi ini berasal dari repository utama [mas-elkhanza/simrs-khanza](https://github.com/mas-elkhanza/simrs-khanza), kemudian dikustomisasi dan diunggah ke repository [itbhinamigas-hub/Simrs_khanza_2027](https://github.com/itbhinamigas-hub/Simrs_khanza_2027).

Setiap commit terbaru dari repository utama yang ditinjau atau diterapkan ke proyek ini harus dicatat secara detail di `catatan.md`, meliputi:

- Tanggal, hash, dan pesan commit upstream.
- Ringkasan perubahan serta file atau fitur yang terdampak.
- Penyesuaian yang diperlukan untuk kustomisasi proyek ini, termasuk konflik atau perubahan yang tidak diterapkan beserta alasannya.
- Validasi atau pengujian yang dijalankan dan hasilnya.
- Status penerapan dan, jika tersedia, commit hasil kustomisasi pada repository ini.

Belum ada sinkronisasi commit upstream yang dicatat dalam dokumen ini. Entri riwayat ditambahkan saat commit upstream ditinjau atau diterapkan.

## Dialog login

Warna dialog login diselaraskan dengan palet utama aplikasi:

- Gradasi teal: `RGB(20, 184, 166)` dan `RGB(13, 148, 136)`.
- Latar mint: `RGB(232, 248, 245)` dan `RGB(204, 238, 233)`.
- Warna garis tepi: `RGB(15, 118, 110)`.

Perubahan dicatat pada source [frmUtama.java](src/simrskhanza/frmUtama.java) dan form NetBeans [frmUtama.form](src/simrskhanza/frmUtama.form) agar tidak kembali ke warna lama saat form digenerasi ulang.

## Baris tabel

Warna selang-seling pink pada renderer tabel diganti dengan warna mint `RGB(245, 250, 245)`. Latar peringatan keterlambatan pada renderer monitoring diubah menjadi amber `RGB(255, 237, 213)`.

Renderer yang disesuaikan berada di `src/fungsi/`: `WarnaTable2`, `WarnaTable3`, `WarnaTable4`, `WarnaTablePEWS`, `WarnaTablePEWSD`, `WarnaTableEWSNeonatus`, `WarnaTableMEOWS`, `WarnaTableKelengkapanOperasi`, `WarnaTableKasirRalan`, dan `WarnaTablePengingatMonitoring`.

Sorotan baris tabel aktif dan lapisan transparan renderer kustom diselaraskan dari hijau ke teal tema `RGB(15, 118, 110)` pada `src/widget/Table.java`.

Menu dan label hak akses pengiriman NutritionOrder diubah menjadi `Kirim Nutrition Order Satu Sehat`; kunci izin database `satu_sehat_kirim_nutritionorder` tetap sama.

## Validasi

- File `frmUtama.form` berhasil divalidasi sebagai XML dan konfigurasi warna lama tidak ditemukan pada dialog login.
- Renderer tabel yang diubah berhasil dikompilasi dengan `javac`.
- Build Ant penuh belum dijalankan karena perintah `ant` tidak tersedia di lingkungan.
- Perubahan warna runtime perlu dilihat setelah aplikasi dijalankan ulang.

## Pemeriksaan repo upstream - Mapping diet

Tanggal pemeriksaan: 30 Desember 2026  
Repo upstream: [mas-elkhanza/SIMRS-Khanza](https://github.com/mas-elkhanza/SIMRS-Khanza)

### Commit upstream terbaru yang ditinjau

- Hash: [`b466f50655f033cbe645390c2a34c59f2f73cbb7`](https://github.com/mas-elkhanza/SIMRS-Khanza/commit/b466f50655f033cbe645390c2a34c59f2f73cbb7)
- Tanggal: 30 Desember 2026 00:26:31 UTC.
- Pesan: `Belum fix, PCRA`.
- Commit menyentuh banyak halaman eeksekutif, MCU, dan pasien; satu file Satu Sehat yang berubah adalah `KhanzaHMSServiceSatuSehat/src/khanzahmsservicesatusehat/frmUtama.java`. Tidak ada perubahan pada dialog Mapping Diet maupun `sik.sql`.
- **Commit upstream terakhir yang sudah diterapkan ke snapshot project lokal: `b466f50655f033cbe645390c2a34c59f2f73cbb7`.** Belum ada commit upstream setelah hash tersebut yang diterapkan.

### Hasil perbandingan

- `src/bridging/SatuSehatMapingDiet.java` identik dengan upstream yang diperiksa (Git blob `8e4ee42afdff500e75b4728f83417ddfc2b4655a`).
- `sik.sql` identik dengan upstream yang diperiksa (Git blob `5730928841dfaad537c036c76ece128b1006ddff`).
- `KhanzaHMSServiceSatuSehat/src/khanzahmsservicesatusehat/frmUtama.java` identik dengan upstream yang diperiksa (Git blob `2798fc7556f1e33d0b536c6fb4e3041235473632`).
- `Database/sik_migas202612301300_additive.sql` adalah migrasi khusus database kustom, bukan file upstream. Migrasi ini menyesuaikan skema lama `snomed_code`/`snomed_display` dengan kolom aplikasi `code`/`system`/`display`, menjaga mapping yang sudah terisi, dan mengisi fallback 19 mapping dari dump database lama.

### Keputusan dan validasi

- File sumber dan skema utama yang terkait Mapping Diet sama byte-per-byte dengan upstream pada commit baseline tersebut. Riwayat Git lokal diringkas sebagai commit `448cb08f1f55bd2c53f4f8b85cf5228e61b5dfb8` (`Initial commit`) dan `origin` menunjuk ke fork kustom; hash riwayat lokal itu tidak menggantikan informasi baseline upstream yang sudah diterapkan.
- Pada pemeriksaan ini tidak dilakukan merge ulang. Project tetap memiliki kustomisasi lokal, termasuk migrasi additive database, sehingga tidak dinyatakan identik sepenuhnya dengan repo upstream.
- Seluruh 19 pasangan kode/nama diet pada dump lama cocok dengan data fallback di migrasi. Pemeriksaan statis menemukan tidak ada perintah `DROP`, `DELETE`, atau `TRUNCATE`.
- Migrasi belum dijalankan pada server MySQL/Navicat; hasil runtime perlu dikonfirmasi setelah file migrasi diterapkan.

### Panduan sinkronisasi upstream untuk agent berikutnya

- Baseline upstream yang sudah diterapkan adalah `b466f50655f033cbe645390c2a34c59f2f73cbb7`.
- Saat pemeriksaan 30 Desember 2026, HEAD upstream sama dengan baseline tersebut; jumlah commit upstream yang belum diterapkan: **0**.
- Pada pemeriksaan berikutnya, ambil HEAD dan daftar commit terbaru dari repo upstream. Hitung commit setelah baseline ini; jangan memakai ancestry Git lokal sebagai penentu karena riwayat project lokal berupa snapshot `Initial commit`.
- Bandingkan perubahan tiap commit dengan isi lokal. Tandai sebagai `sudah ada di snapshot`, `diterapkan`, `tidak relevan`, atau `tertunda`; catat hash, file/fitur, alasan, dan bukti singkatnya. Commit yang sudah ada di snapshot tetap dihitung sudah diterapkan walaupun tidak tampak sebagai ancestor di Git lokal.
- Jumlah yang belum diterapkan adalah jumlah commit berstatus `tertunda`. Perbarui baseline hanya setelah seluruh commit di antaranya sudah ditinjau dan statusnya dicatat; jangan menganggap commit upstream baru otomatis sudah diterapkan.
