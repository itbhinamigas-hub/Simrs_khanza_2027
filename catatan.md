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

Riwayat peninjauan dan penerapan commit upstream terbaru dicatat pada bagian pemeriksaan repo upstream di bawah.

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

## Sinkronisasi repo upstream - PCRA dan RKO

Tanggal pemeriksaan: 31 Desember 2026
Repo upstream: [mas-elkhanza/SIMRS-Khanza](https://github.com/mas-elkhanza/SIMRS-Khanza)
HEAD upstream: [`c279fa7a2f9ca6134676d511749db3d41bcafc5c`](https://github.com/mas-elkhanza/SIMRS-Khanza/commit/c279fa7a2f9ca6134676d511749db3d41bcafc5c)
Update upstream terakhir yang diterapkan ke project lokal: commit [`6c1b7945fbd7e22dc93cdb6a4f0da104b62f267e`](https://github.com/mas-elkhanza/SIMRS-Khanza/commit/6c1b7945fbd7e22dc93cdb6a4f0da104b62f267e), diterapkan pada **31 Desember 2026 (WIB)**.

### Commit setelah baseline sebelumnya

- [`6c1b7945fbd7e22dc93cdb6a4f0da104b62f267e`](https://github.com/mas-elkhanza/SIMRS-Khanza/commit/6c1b7945fbd7e22dc93cdb6a4f0da104b62f267e), 30 Desember 2026 14:03:53 UTC, `Belum fix, PCRA` — **diterapkan secara selektif**. Diterapkan perubahan source lintas Java/PHP/JavaScript, form, serta template laporan Jasper. Mencakup akses Rencana Kebutuhan Obat (RKO), tabel VEN, dan perbaikan pada modul Satu Sehat/PCRA dan webapps. File laporan hasil ekspor HTML, cache `.iyem`, output `.class`, direktori `build`/`dist`, serta `nbproject/private` tidak disalin karena berupa data runtime, artefak build, atau konfigurasi IDE lokal. Template Excel `FormatRencanaKebutuhanObat.xls` disertakan; `.gitignore` tetap mengabaikan ekspor `.xls` lain.
- [`5943d760810dbc561ea6705d97235a6089933b9a`](https://github.com/mas-elkhanza/SIMRS-Khanza/commit/5943d760810dbc561ea6705d97235a6089933b9a), 30 Desember 2026 14:06:31 UTC, `Belum fix, PCRA` — **tidak relevan untuk source**. Hanya mengubah waktu selesai pada header dump `sik.sql`; tidak diterapkan.
- [`c279fa7a2f9ca6134676d511749db3d41bcafc5c`](https://github.com/mas-elkhanza/SIMRS-Khanza/commit/c279fa7a2f9ca6134676d511749db3d41bcafc5c), 30 Desember 2026 14:11:14 UTC, `Belum fix, PCRA` — **tidak diterapkan pada dump data**. Hanya mengubah satu baris data contoh di `sik.sql`; dump lokal dipertahankan.

### Penyesuaian dan skema database

- `src/setting/DlgUser.java` menerima izin RKO dari upstream; label lokal `Kirim Nutrition Order Satu Sehat` dipertahankan. Perubahan akses RKO pada `DlgUpdateUser.java` dan `frmUtama.java` ikut diterapkan.
- `frmUtama.form` lokal sudah memuat tanggal `30/12/2026` dari upstream dan kustomisasi warna login tetap dipertahankan.
- `sik.sql` tidak ditimpa. Tiga tabel skema upstream (`rencana_kebutuhan_obat`, `detail_rencana_kebutuhan_obat`, `ven_barang_medis`) dan kolom izin `user.rencana_kebutuhan_obat` ditambahkan secara idempoten di file terpisah [sik_migas_additive2.sql](Database/sik_migas_additive2.sql), tanpa menyalin baris data contoh. File ini dijalankan setelah migrasi [sik_migas202612301300_additive.sql](Database/sik_migas202612301300_additive.sql).
- Migrasi tetap mempertahankan skema/data lokal dan migration mapping diet. `.gitignore` mengecualikan dump SQL lokal, tetapi mengizinkan kedua file migrasi additive serta template RKO.

### Validasi dan status

- Dry-run patch upstream berhasil; penerapan perubahan source/resource berakhir dengan exit code 0.
- 48 form NetBeans `.form` dan 506 template `.jrxml` yang berubah berhasil diparse sebagai XML.
- `src/inventory/DlgDaruratStok.java` sama byte-per-byte dengan file upstream pada HEAD.
- `git diff --check` menemukan 311 temuan whitespace pada baris upstream (110 trailing whitespace dan 201 spasi sebelum tab); tidak dilakukan format massal agar perubahan tetap terbatas.
- Build penuh belum dijalankan karena `ant` tidak tersedia. Migrasi belum dijalankan pada MySQL; runtime RKO tetap perlu divalidasi setelah migrasi diterapkan.
- Commit upstream yang sudah ditinjau sampai HEAD: `c279fa7a2f9ca6134676d511749db3d41bcafc5c`. Tidak ada commit setelah baseline yang berstatus tertunda. Belum dibuat commit lokal.

### Panduan sinkronisasi upstream untuk agent berikutnya

- Baseline upstream yang sudah ditinjau sampai HEAD adalah `c279fa7a2f9ca6134676d511749db3d41bcafc5c`.
- Pada pemeriksaan 30 Desember 2026 sebelum sinkronisasi ini, HEAD upstream sama dengan baseline saat itu (`b466f50655f033cbe645390c2a34c59f2f73cbb7`) dan belum ada commit tertunda.
- Pada pemeriksaan berikutnya, ambil HEAD dan daftar commit terbaru dari repo upstream. Hitung commit setelah baseline ini; jangan memakai ancestry Git lokal sebagai penentu karena riwayat project lokal berupa snapshot `Initial commit`.
- Bandingkan perubahan tiap commit dengan isi lokal. Tandai sebagai `sudah ada di snapshot`, `diterapkan`, `tidak relevan`, atau `tertunda`; catat hash, file/fitur, alasan, dan bukti singkatnya. Commit yang sudah ada di snapshot tetap dihitung sudah diterapkan walaupun tidak tampak sebagai ancestor di Git lokal.
- Jumlah yang belum diterapkan adalah jumlah commit berstatus `tertunda`. Perbarui baseline hanya setelah seluruh commit di antaranya sudah ditinjau dan statusnya dicatat; jangan menganggap commit upstream baru otomatis sudah diterapkan.
