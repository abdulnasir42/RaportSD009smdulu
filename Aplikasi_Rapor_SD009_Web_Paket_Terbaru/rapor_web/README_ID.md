# Aplikasi Rapor Web — SD Negeri 009 Samarinda Ulu

Versi web ini mengubah aplikasi rapor berbasis file/browser menjadi aplikasi bersama yang memakai:

- **Login email dan kata sandi** melalui Supabase Auth.
- **Penyimpanan pusat/cloud** sehingga data yang dimasukkan pengguna tersimpan pada basis data sekolah.
- **Sinkronisasi langsung** untuk pengguna yang sedang membuka aplikasi.
- **Persetujuan akun oleh administrator** agar data murid tidak dapat diakses oleh pengunjung umum.
- **Pengelolaan akun** dari menu Pengguna (khusus administrator).
- **Pemeriksaan versi data** untuk mencegah perubahan yang lebih lama menimpa data yang baru disimpan pengguna lain.

Semua akun berstatus aktif sebagai **Guru/Staf** dapat mengelola data rapor sekolah bersama. Administrator juga dapat menyetujui/menonaktifkan akun dan menjadikan pengguna lain sebagai administrator.

## Input nilai dan pilihan deskripsi TP

Pada tabel input nilai, setiap baris hanya menampilkan label **TP1–TP10** dan satu kolom **Nilai (0–100)**. Nilai dapat diketik dan diedit.

Klik label **TP1**, **TP2**, hingga **TP10** untuk membuka uraian tujuan pembelajaran yang dapat diedit serta memilih bagaimana uraian tersebut digunakan pada deskripsi cetak rapor:

- **Optimal** — uraian TP masuk ke kalimat capaian optimal.
- **Perlu Dioptimalkan** — uraian TP masuk ke kalimat penguatan pembelajaran.
- **Tidak digunakan** — uraian TP tidak dimasukkan ke deskripsi.

Pilihan tersebut muncul hanya setelah label TP diklik; tabel utama tidak lagi menampilkan kolom keterangan atau legenda warna. Rata-rata nilai dihitung otomatis dari TP yang sudah memiliki angka. Nilai pada cetak rapor dan leger dibulatkan ke bilangan bulat terdekat. Deskripsi capaian kompetensi hanya menggunakan uraian TP yang dipilih sebagai Optimal atau Perlu Dioptimalkan; angka nilai tidak dicantumkan dalam paragraf deskripsi.

## Menu Tujuan Pembelajaran (TP) per jenjang kelas

Menu **Tujuan Pembelajaran (TP)** menyediakan pilihan jenjang **Kelas I, II, III, IV, V, dan VI** serta daftar mata pelajaran yang menyesuaikan jenjang tersebut. Uraian TP1–TP10 disimpan terpisah untuk setiap jenjang dan mata pelajaran; perubahan pada satu kelas tidak menimpa TP jenjang lain. Uraian yang disimpan digunakan kembali pada menu Input Nilai dan deskripsi capaian saat cetak rapor.

Aturan daftar mapel mengikuti pengaturan aplikasi: IPAS dan Bahasa Inggris ditampilkan mulai kelas III, sedangkan Koding dan Kecerdasan Artifisial hanya untuk kelas V–VI. Mata pelajaran agama tersedia sebagai referensi per agama; pada input nilai, yang ditampilkan tetap mengikuti agama masing-masing murid. Mapel nonaktif dapat dilihat dan disiapkan TP-nya melalui menu ini, tetapi tidak masuk ke input nilai sampai diaktifkan pada Identitas Sekolah.

**Catatan kelengkapan sumber:** workbook yang menjadi sumber awal aplikasi adalah rapor **kelas V**. Karena itu, uraian bawaan yang telah tersedia berasal dari referensi kelas V. Untuk kelas I–IV dan VI, menu dan daftar mata pelajarannya sudah tersedia otomatis, tetapi kolom TP disediakan untuk diisi atau disesuaikan dengan ATP yang benar-benar digunakan sekolah. Aplikasi tidak menyalin TP kelas V ke jenjang lain agar tidak menampilkan tujuan pembelajaran yang keliru.

## Input nilai melalui Excel (format sederhana empat kolom)

Pada menu **Input Nilai** tersedia tombol **Unduh Template Excel** dan **Unggah Excel Nilai**.

Template baru menggunakan hanya empat kolom pada lembar `Input_Nilai`:

1. **Nama Murid**
2. **Kelas**
3. **Mata Pelajaran**
4. **Nilai**

Saat template diunduh dari menu Input Nilai, nama murid, kelas, dan mata pelajaran aktif akan diisi otomatis mengikuti filter kelas, mata pelajaran, dan nama murid yang sedang dipilih. Guru dapat memeriksa atau mengubah tiga kolom tersebut, lalu mengisi/mengubah satu kolom Nilai (0–100). Satu baris mewakili satu murid untuk satu mata pelajaran.

Untuk mengunggah:

1. Pilih kelas dan mata pelajaran pada menu Input Nilai.
2. Klik **Unduh Template Excel** agar daftar murid dan mapel yang sesuai terisi otomatis.
3. Isi atau ubah kolom **Nilai**. Pastikan nama murid, kelas, dan mata pelajaran cocok dengan Data Murid dan daftar mapel aktif.
4. Biarkan nilai kosong agar nilai lama tidak berubah. Ketik `HAPUS` pada kolom Nilai untuk mengosongkan nilai yang tersimpan.
5. Simpan sebagai `.xlsx`, lalu klik **Unggah Excel Nilai**. Tunggu pesan hasil impor: versi offline akan mengonfirmasi penyimpanan pada perangkat, sedangkan versi web akan mengonfirmasi setelah database sekolah menerima perubahan.

Aplikasi mencocokkan murid berdasarkan nama dan kelas, lalu mencocokkan mata pelajaran berdasarkan nama mapel aktif yang sesuai dengan kelas serta agama murid. Nama murid harus sudah terdaftar pada menu Data Murid; file Excel ini tidak menambah murid baru. Bila terdapat nama yang sama dalam satu kelas, baris tersebut dilewati dan aplikasi memberi catatan agar identitas diperjelas. Setelah impor berhasil, nilai langsung ditulis ke data murid dan dipersistenkan otomatis. Pada versi offline, nilai diverifikasi tersimpan di penyimpanan browser/perangkat. Pada versi web, aplikasi menunggu konfirmasi penyimpanan ke Supabase sebelum menyatakan nilai tersinkron; jika server belum mengonfirmasi, aplikasi menyampaikan bahwa salinan lokal sudah tersimpan tetapi sinkronisasi perlu diperiksa.

Nilai harus berupa angka 0–100. Kolom Nilai yang kosong tidak mengubah nilai lama. Nilai `HAPUS` mengosongkan nilai di aplikasi. **Status TP dan deskripsi capaian tidak dimasukkan ke Excel**: status TP yang sudah dipilih melalui tombol TP di aplikasi tetap dipertahankan, sedangkan deskripsi capaian tetap dibuat otomatis dari status TP dan uraian TP aktif.

Template umum empat kolom juga disertakan pada paket dengan nama `Template_Excel_Input_Nilai_SD009_Samarinda_Ulu.xlsx`. Template umum menyediakan dropdown Kelas dan Mata Pelajaran. Untuk cara paling mudah, unduh template langsung dari menu Input Nilai karena daftar nama, kelas, mata pelajaran, dan nilai yang sudah tersimpan telah disesuaikan dengan pilihan aplikasi saat itu.

Pembaca Excel menggunakan SheetJS Community Edition versi 0.20.3 yang dimuat dari CDN resmi ketika tombol Excel digunakan. Karena itu perangkat perlu terhubung ke internet saat mengunduh atau mengimpor Excel. Isi file diproses di browser; pada versi web, perubahan nilai disimpan melalui sinkronisasi Supabase yang sudah ada.

## A. Yang diperlukan

1. Akun Supabase untuk basis data dan login.
2. Layanan hosting situs statis, misalnya Netlify, Vercel, atau GitHub Pages.
3. Komputer untuk pengaturan awal.

Paket ini adalah **paket siap dipasang**, belum merupakan alamat website publik. Pemilik sekolah perlu menghubungkan project Supabase dan mengunggah folder ini ke akun hosting milik sekolah. Alamat publik tidak dapat diterbitkan tanpa akses ke akun hosting/domain sekolah.

## B. Menyiapkan Supabase

1. Buat project baru di Supabase.
2. Buka menu **SQL Editor**.
3. Buka file `supabase/setup.sql`, salin seluruh isinya, kemudian jalankan di SQL Editor.
4. Buka **Project Settings / API** dan salin:
   - Project URL.
   - Publishable key (atau anon key untuk project lama).
5. Buka file `config.js`, kemudian isi nilai berikut:

```js
window.RAPOR_CONFIG = {
  supabaseUrl: "https://PROJECT-ANDA.supabase.co",
  supabaseKey: "PUBLISHABLE-ATAU-ANON-KEY"
};
```

**Jangan menaruh `service_role` key di `config.js` atau di browser.** Hanya publishable/anon key yang boleh digunakan di sisi aplikasi web. Keamanan akses data diatur oleh kebijakan RLS pada database.

## C. Mengunggah website

Cara mudah menggunakan Netlify:

1. Simpan folder `rapor_web` yang berisi `index.html`, `config.js`, `README_ID.md`, dan folder `supabase`.
2. Masuk ke Netlify dan pilih opsi untuk menambahkan/deploy situs secara manual (drag-and-drop).
3. Unggah folder situs (file `index.html` harus berada di akar folder yang dipublikasikan).
4. Netlify akan memberikan alamat website. Bagikan alamat tersebut kepada guru/staf sekolah yang perlu memakai aplikasi.
5. Tambahkan alamat website itu sebagai URL situs/redirect yang diizinkan di pengaturan Authentication Supabase jika diminta.

Pilihan hosting lain dapat digunakan selama mendukung file HTML/JavaScript statis dan HTTPS.

## D. Membuat administrator pertama

1. Buka alamat website yang sudah dipublikasikan.
2. Pilih **Daftar akun** dan daftarkan email administrator sekolah.
3. Jika Supabase meminta verifikasi email, buka email tersebut dan lakukan verifikasi.
4. Setelah pengguna muncul di Supabase, buka **SQL Editor** dan jalankan query berikut dengan mengganti emailnya:

```sql
update public.rapor_profiles
set role = 'admin', approved = true
where lower(email) = lower('email-admin-sekolah@contoh.id');
```

5. Keluar dari aplikasi lalu masuk kembali menggunakan akun tersebut.
6. Menu **Pengguna** akan tersedia. Admin dapat menyetujui akun guru/staf yang baru mendaftar.

Jangan membagikan akun admin kepada seluruh pengguna. Setiap guru/staf sebaiknya menggunakan akun sendiri.

## E. Mengajak guru/staf menggunakan aplikasi

1. Guru/staf membuka alamat web dan mendaftar menggunakan email sendiri.
2. Admin membuka menu **Pengguna**.
3. Admin mencentang status **Aktif** untuk akun yang diizinkan, lalu menekan **Simpan**.
4. Pengguna tersebut keluar dan masuk kembali. Setelah disetujui, ia dapat melihat dan mengelola data rapor yang sama.

Akun yang belum disetujui tidak dapat membaca atau mengubah data rapor.

## F. Memindahkan data dari aplikasi HTML lama

Karena browser/file lokal dan website memiliki penyimpanan yang berbeda, pindahkan data lama satu kali:

1. Buka aplikasi HTML lama pada browser/perangkat yang berisi data saat ini.
2. Masuk ke menu **Cadangan Data** dan ekspor cadangan JSON.
3. Buka versi website dan masuk menggunakan akun yang telah disetujui.
4. Masuk ke menu **Cadangan Data**, kemudian pulihkan/impor file JSON tadi.
5. Tunggu status di bagian atas menjadi **Tersimpan di server • Semua pengguna tersinkron**.
6. Minta pengguna lain masuk untuk memastikan data sekolah sudah terlihat.

Lakukan pemindahan ini hanya sekali untuk data awal. Jangan memulihkan cadangan lama di atas data terbaru karena proses pemulihan akan mengganti data sekolah dengan isi cadangan tersebut.

## G. Sinkronisasi dan penggunaan bersama

- Perubahan disimpan otomatis ke server setelah jeda singkat.
- Ketika pengguna lain menyimpan perubahan, halaman yang sedang terbuka akan menerima pembaruan secara langsung.
- Bila dua pengguna mengubah data pada waktu yang hampir bersamaan, aplikasi akan menampilkan peringatan konflik. Unduh salinan lokal terlebih dahulu, lalu pilih **Muat data server** untuk mengambil versi terbaru. Periksa kembali perubahan lokal yang belum terkirim dan masukkan ulang bila diperlukan.
- Hindari mengedit data murid/kelas yang sama secara bersamaan untuk mengurangi konflik.

## H. Perlindungan data dan cadangan

Data rapor memuat informasi pribadi murid. Batasi akses hanya kepada guru/staf yang berwenang, gunakan kata sandi yang kuat, jangan berbagi akun, dan jangan memasang `service_role` key di website. Lakukan ekspor cadangan secara berkala melalui menu **Cadangan Data**. Akses ke data cloud dibatasi pada akun yang disetujui melalui Row Level Security.

---

## Struktur paket

- `index.html` — aplikasi rapor dengan login dan sinkronisasi cloud.
- `config.js` — URL project dan publishable/anon key Supabase (diisi pengelola).
- `supabase/setup.sql` — pembuatan tabel, trigger akun, aturan keamanan RLS, dan fungsi sinkronisasi.

## Tata letak Input Nilai terbaru

Pada versi terbaru, setiap murid ditampilkan dalam satu baris tabel dengan kolom No., Nama Murid, Nilai, Status TP, dan Deskripsi Capaian Kompetensi. Tombol TP1–TP10 tersusun dalam 2 baris dan 5 kolom; deskripsi capaian ditempatkan di sisi kanan tombol TP. Di samping pilihan mata pelajaran tersedia dropdown nama murid yang terisi otomatis dari daftar murid yang sesuai dengan mapel. Pilihan “Semua murid” menampilkan seluruh murid, sedangkan pemilihan satu nama menyaring tabel ke murid tersebut. Status tombol tetap berputar dari abu-abu (Tidak Dinilai), hijau (Optimal), lalu kuning (Perlu Bimbingan).

## Tujuan Pembelajaran otomatis per jenjang dan semester

Menu TP sekarang menyiapkan 10 TP untuk setiap mata pelajaran aktif, kelas I sampai VI, dan semester 1 maupun 2 secara terpisah. Kelas I–II menggunakan Fase A, kelas III–IV Fase B, dan kelas V–VI Fase C. TP untuk Pendidikan Agama dan Budi Pekerti dirancang sebagai turunan CP20 (Keputusan Kepala BKPDM No. 020 Tahun 2026); mata pelajaran umum dirancang sebagai turunan CP C46 (Keputusan Kepala BSKAP No. 046/H/KR/2025). Bahasa Kutai dan muatan lokal merupakan rancangan lokal sekolah/daerah, bukan CP nasional C46.

TP semester 1 dan semester 2 disimpan terpisah. Mengubah semester di menu TP mengubah semester rapor aktif; hanya TP dan data nilai semester yang sedang dipilih yang digunakan pada input nilai dan cetak rapor. Mata pelajaran berstatus nonaktif tidak ditampilkan pada menu TP, input nilai, leger, atau cetak rapor. Untuk mengaktifkan kembali, ubah statusnya di Identitas Sekolah.

TP otomatis merupakan rancangan turunan CP dan perlu ditelaah serta disahkan guru mata pelajaran/tim kurikulum menjadi ATP operasional sekolah sebelum digunakan sebagai dokumen perencanaan resmi.


## TP Otomatis per kelas, mata pelajaran, dan semester

- Menu Tujuan Pembelajaran menyediakan TP1–TP10 untuk kelas I sampai VI dan Semester 1 serta Semester 2.
- Kelas I–II menggunakan fase A, kelas III–IV fase B, dan kelas V–VI fase C.
- Pendidikan Agama dan Budi Pekerti menggunakan acuan CP20 (Kepka BKPDM 020 Tahun 2026); mata pelajaran lain menggunakan CP C46 (Kepka BSKAP 046/H/KR/2025). Bahasa Kutai/muatan lokal disusun sebagai rancangan muatan lokal sekolah/daerah, bukan CP nasional C46.
- Daftar semester adalah rancangan TP/ATP turunan CP fase yang perlu ditinjau dan disahkan guru/tim kurikulum sekolah; dokumen CP menetapkan capaian per fase, bukan pembagian TP semester yang baku.
- TP disimpan terpisah per jenjang, mata pelajaran, dan semester. Saat semester dipilih, hanya TP dan nilai semester itu yang dipakai pada Input Nilai dan cetak rapor.
- Daftar Mapel pada TP, Input Nilai, leger, dan rapor hanya menampilkan mata pelajaran yang berstatus Aktif dan sesuai jenjang. Mapel nonaktif dapat diaktifkan kembali pada Identitas Sekolah.
- Mapel dengan pembatasan jenjang tetap mengikuti pengaturan aplikasi: IPAS dan Bahasa Inggris untuk kelas III–VI; Koding dan Kecerdasan Artifisial untuk kelas V–VI. Mapel agama di Input Nilai disesuaikan dengan agama murid.


## Pengelolaan Data Murid berdasarkan kelas/rombel

Menu **Data Murid** menyediakan dropdown **Pilih kelas / rombel** untuk menyaring daftar nama sesuai IA–VID. Setiap data murid memiliki kelas/rombel tersendiri; kelas wajib dipilih ketika menambah atau mengubah data murid. Kolom Kelas juga tampil pada tabel Data Murid. Pilihan awal mengikuti kelas yang dipilih pada Identitas Sekolah, sedangkan opsi **Semua kelas** dapat digunakan untuk melihat seluruh murid.

Untuk data cadangan versi lama yang belum menyimpan kelas masing-masing murid, aplikasi akan mengisi kelas berdasarkan kelas yang sedang dipilih pada Identitas Sekolah saat daftar Data Murid dibuka. Periksa kembali penempatan kelas hasil migrasi, terutama bila cadangan lama sebelumnya berisi murid dari beberapa rombel.

## Beranda: ringkasan per jenjang

Beranda menampilkan jumlah murid untuk kelas I–VI (gabungan seluruh rombel A–D), rincian jumlah murid per rombel, serta daftar mata pelajaran berstatus aktif yang berlaku pada jenjang tersebut. Aturan jenjang otomatis mengikuti konfigurasi aplikasi: IPAS dan Bahasa Inggris untuk kelas III–VI, serta Koding dan Kecerdasan Artifisial untuk kelas V–VI. Pendidikan Agama diringkas sebagai satu kelompok karena mapel agama yang muncul saat pengisian mengikuti agama masing-masing murid. Angka dan daftar mapel dihitung dari Data Murid dan pengaturan Mata Pelajaran saat Beranda dibuka.

## Catatan Wali Kelas otomatis menurut jenjang

Pada menu **Kehadiran dan Catatan Wali Kelas**, pilih murid terlebih dahulu. Dropdown catatan akan otomatis menyesuaikan jenjang kelas murid tersebut (kelas I sampai VI) dan menawarkan beberapa pola catatan sesuai tahap perkembangan. Pilihan dropdown mengisi kolom catatan secara otomatis; isi catatan tetap dapat disunting. Pilihan **Catatan khusus — tulis sendiri** tersedia untuk kondisi yang memerlukan narasi khusus, dan **Kosongkan catatan** untuk menghapus isi catatan. Pada cetak rapor, kata “Ananda” pada narasi template otomatis diganti dengan nama murid yang dicetak.

## Catatan Wali Kelas dan kegiatan kokurikuler otomatis (pembaruan)

- Dropdown **Catatan Wali Kelas** menyesuaikan kelas murid yang sedang dipilih. Setiap jenjang I–VI memiliki delapan pilihan narasi (lima pilihan awal dan tiga pilihan tambahan yang sesuai tahap perkembangan). Pilihan akan mengisi kolom catatan dan masih dapat disunting secara manual.
- Tema kokurikuler tetap terdiri dari **8 Dimensi Profil Lulusan**, **7 Kebiasaan Anak Hebat**, dan **Disiplin Ilmu**.
- Dropdown **Nama kegiatan** kini menampilkan daftar kegiatan khusus untuk tema yang dipilih. Ketika tema diubah, kegiatan pertama yang sesuai otomatis dipilih. Kegiatan yang ditambahkan sendiri disimpan untuk tema aktif saja dan tidak bercampur dengan tema lain.
- Jika data lama memiliki tema kokurikuler tetapi belum memiliki nama kegiatan, aplikasi akan mengisi kegiatan pertama yang sesuai secara otomatis.
- Deskripsi kokurikuler tetap dibuat otomatis berdasarkan tema dan pilihan pendukung, dan pada cetak rapor nama murid menggantikan sapaan “Ananda”.

## Pembaruan cetak rapor (Desember 2026)
- Halaman Cetak Rapor menyediakan pilihan kelas/rombel yang memiliki murid terdaftar.
- Dropdown nama murid hanya menampilkan murid pada kelas/rombel yang dipilih.
- Kelas, fase, dan wali kelas pada rapor diambil dari kelas murid yang sedang dicetak.
- Footer rapor menampilkan nama sekolah, tahun pelajaran, kelas murid, semester dalam format lengkap (Semester 1 (Satu) / Semester 2 (Dua)), serta nama murid terpilih.
- Tipografi cetak rapor menggunakan Cambria 9 pt; paragraf deskripsi rata kiri-kanan.

## Pembaruan Input Nilai dan Leger (5 Desember 2026)

- Jika rombel yang dipilih belum memiliki mata pelajaran aktif, halaman Input Nilai menampilkan pesan dan kembali ke pilihan tombol kelas I–VI/rombel IA–VID. Jika rombel belum memiliki murid, aplikasi menampilkan pesan yang sesuai dan juga menyediakan pilihan kelas.
- Leger Nilai memiliki dua filter: jenjang kelas I–VI dan rombel. Daftar rombel pada filter kedua otomatis mengikuti jenjang yang dipilih.
- Leger menampilkan Total Nilai, Rata-rata, dan Peringkat. Total dan rata-rata dihitung dari nilai mata pelajaran aktif yang sudah diisi; nilai kosong tidak dihitung. Peringkat menggunakan rata-rata dalam lingkup rombel atau jenjang yang dipilih. Nilai rata-rata yang sama memperoleh peringkat yang sama.

## Filter Kehadiran berdasarkan jenjang dan rombel

Menu **Kehadiran dan Catatan Wali Kelas** sekarang menyediakan pilihan Jenjang Kelas I–VI, kemudian pilihan rombel otomatis dibatasi ke jenjang tersebut. Pilihan Semua Rombel hanya menampilkan murid dalam jenjang terpilih. Jika rombel tertentu dipilih, daftar murid hanya menampilkan murid pada rombel itu. Data kehadiran dan catatan wali kelas tetap tersimpan pada masing-masing murid dan tidak berpindah ketika filter diganti.

## Pembaruan Biodata Murid dan Cetak Rapor (5 Desember 2026)
- Pada formulir Tambah/Ubah Murid, alamat sekolah tampil otomatis sebagai informasi hanya-baca dari menu Identitas Sekolah.
- Alamat tempat tinggal murid dan alamat orang tua/wali dikelola melalui tombol **Biodata** pada daftar Data Murid.
- Alamat pribadi tidak ditampilkan pada daftar umum Data Murid maupun cetak rapor; alamat tersebut hanya tersedia pada tampilan Biodata Murid.
- Nama murid ditampilkan pada cetak rapor di atas bagian data kelas.
