Bantu saya melakukan sinkronisasi commit terbaru dari repo asli SIMRS Khanza ke repo saya (`https://github.com/itbhinamigas-hub/Simrs_khanza_2027.git`) dengan memprioritaskan keamanan kustomisasi, keterbacaan diff, dan kesiapan build Java.

Konteks repo:
- Upstream (repo asli): https://github.com/mas-elkhanza/simrs-khanza.git
- Origin (repo saya): https://github.com/itbhinamigas-hub/Simrs_khanza_2027.git
- Stack: Java desktop (NetBeans/Swing), modul kustom, serta bridging BPJS & SATUSEHAT.

Jalankan langkah berikut secara berurutan dan STOP untuk konfirmasi di setiap titik yang ditandai:

1. **Audit & Snapshot Awal**
   - Jalankan `git status`, `git branch -vv`, dan `git remote -v`.
   - Jika ada uncommitted changes, berhenti dan minta saya commit/stash dulu.
   - Buat branch cadangan `backup-sync-YYYYMMDD` dari branch aktif saat ini.
   - Buat juga branch kerja baru `sync/khanza-YYYYMMDD` dari branch aktif (jangan langsung mengotori branch utama jika belum teruji).

2. **Fetch & Identifikasi Target Upstream**
   - Tambahkan remote `upstream` ke `https://github.com/mas-elkhanza/simrs-khanza.git` jika belum ada.
   - Jalankan `git fetch upstream --tags --prune`.
   - Deteksi nama branch utama `upstream` (misalnya `master` atau `main`) dan tampilkan ringkasan: jumlah commit baru, rentang tanggal, serta daftar file yang berubah di `upstream` yang juga pernah saya ubah di branch saya.

3. **Evaluasi Risiko Sebelum Merge**
   - Klasifikasikan file yang beririsan ke dalam 3 kategori:
     - **Aman (tidak beririsan):** bisa langsung masuk.
     - **Sensitif (bridging, query SQL, auth, config, form utama):** wajib review diff sebelum digabung.
     - **Kustom murni (file/package milik saya):** pertahankan penuh.
   - **[STOP & TANYA SAYA]** Tampilkan rekap kategori di atas dan tanya apakah saya lanjut `git merge` penuh ke `sync/khanza-YYYYMMDD` atau beralih ke `cherry-pick` commit terpilih.

4. **Eksekusi Merge & Resolusi Konflik Terkendali**
   - Jika lanjut merge, jalankan `git merge --no-commit --no-ff upstream/<branch-utama>`.
   - Jika ada `CONFLICT`, JANGAN resolve otomatis secara membabi buta. Proses satu per satu:
     - Tampilkan blok `<<<<<<< HEAD` (kustom saya) vs `>>>>>>> upstream/...` (perubahan asli).
     - Pertahankan logika kustom, validasi, UI/layout, dan bridging milik saya; serap hanya perbaikan bug, field baru, endpoint/schema update, atau kompatibilitas dari upstream.
     - Setelah selesai per file, tampilkan `git diff --check` dan ringkasan perubahan semantiknya.

5. **Validasi pasca-merge (Wajib sebelum commit final)**
   - Periksa apakah ada marker konflik tersisa (`<<<<<<<`, `=======`, `>>>>>>>`).
   - Cek file sensitif (`config`, kredensial, keystore, `.env`, SQL dump) agar tidak tertimpa atau terekspos.
   - Jalankan pengecekan build/kompilasi yang tersedia di workspace (atau beri perintah exact untuk *Clean and Build* di NetBeans jika build tool CLI tidak tersedia).
   - Tampilkan `git diff --stat` antara `backup-sync-YYYYMMDD` dan hasil merge.

6. **Finalisasi**
   - **[STOP & TANYA SAYA]** Minta persetujuan sebelum `git commit` merge dan `git push origin sync/khanza-YYYYMMDD`.
   - Setelah di-merge ke branch utama repo saya, siapkan catatan rilis singkat (file kustom yang terdampak + hal yang perlu ditest manual di UI/bridging).
