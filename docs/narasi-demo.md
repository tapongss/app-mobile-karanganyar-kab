# Narasi Demo Aplikasi Karanganyar Kab

Dokumen ini berisi naskah demo aplikasi dalam Bahasa Indonesia. Ada versi lengkap
(±8 menit) dan versi singkat (±3 menit), plus persiapan dan antisipasi pertanyaan.

---

## A. Persiapan sebelum tampil

1. Jalankan aplikasi versi terbaru (`flutter run`) di perangkat atau emulator.
2. **Buat satu akun percobaan sebelum demo.** Belum ada akun demo bawaan, jadi
   daftar lewat tab **Daftar**, lalu masukkan 6 digit kode yang tampil di layar
   verifikasi. Catat username dan kata sandinya.
3. Siapkan koneksi internet. Data layanan, agenda, dan berita tampil tanpa
   internet, tetapi tautan ke situs OPD, peta, dan panggilan telepon memerlukan
   koneksi/aplikasi pendukung.
4. Setel mode terang, ukuran teks 100%, dan matikan notifikasi agar layar bersih.
5. Jangan memakai data pribadi asli saat demo publik. Gunakan nama dan email
   contoh.
6. Jika ingin mendemokan registrasi secara langsung, siapkan email dan username
   baru supaya tidak bentrok dengan akun yang sudah ada.

Contoh data registrasi:

- Nama: Budi Santoso
- Username: budi_demo
- Email: budi.demo@example.com
- No. HP: 081234567890
- Alamat: Jl. Diponegoro No. 10, Karanganyar
- Kata sandi: demo1234

---

## B. Peta demo (versi lengkap, ±8 menit)

| Waktu | Bagian | Yang ditunjukkan |
| --- | --- | --- |
| 0:00–0:30 | Pembuka | Splash dan tujuan aplikasi |
| 0:30–1:15 | Masuk | Login username/email |
| 1:15–2:15 | Registrasi | Form daftar dan verifikasi email |
| 2:15–3:30 | Beranda | Header, 9 pintasan, Si KARA, Cek Fakta, banner |
| 3:30–4:15 | Pencarian | Cari layanan dan berita sekaligus |
| 4:15–5:15 | Layanan | Filter kategori dan detail layanan |
| 5:15–6:00 | Aduan | Form aduan masyarakat |
| 6:00–6:30 | Layanan Darurat | Nomor darurat |
| 6:30–7:15 | Agenda & Berita | Jadwal dan kabar daerah |
| 7:15–8:00 | Profil & penutup | Data akun, aksesibilitas, keluar |

---

## C. Naskah lengkap

### Adegan 1 — Pembuka (0:00–0:30)

**Aksi:** Tampilkan layar splash, lalu tekan **Mulai**.

**Narasi:**

> "Selamat pagi, Bapak/Ibu. Hari ini saya akan mendemokan **Karanganyar Kab**,
> aplikasi layanan publik Kabupaten Karanganyar dalam satu genggaman.
>
> Aplikasi ini dirancang untuk memudahkan warga menemukan layanan perangkat
> daerah, membaca berita dan agenda daerah, menyampaikan aduan, serta mengakses
> kanal resmi pemerintah dengan cepat.
>
> Kita mulai dari halaman masuk."

### Adegan 2 — Masuk (0:30–1:15)

**Aksi:** Tunjukkan halaman login. Isi username dan kata sandi akun percobaan,
lalu tekan **Masuk**. (Jika akun belum ada, lompat ke Adegan 3 lebih dulu.)

**Narasi:**

> "Halaman masuk memakai satu akun untuk semua layanan. Pengguna bisa masuk
> memakai **username atau email** — jadi tidak perlu menghafal dua bentuk
> identitas.
>
> Ada juga pilihan **Daftar** di bagian atas, tautan **Lupa kata sandi**, dan
> catatan bahwa data pribadi dilindungi sesuai UU Perlindungan Data Pribadi.
>
> Setelah masuk, pengguna akan melewati verifikasi kode 6 digit. Pada versi
> prototipe ini, kode ditampilkan langsung di layar karena belum tersambung ke
> server email. Untuk demo, saya akan mendaftarkan akun baru agar Bapak/Ibu bisa
> melihat alurnya dari awal."

### Adegan 3 — Registrasi dan verifikasi (1:15–2:15)

**Aksi:** Tekan tab **Daftar**. Isi data diri dan data akun. Tekankan kolom
**Email** wajib. Centang syarat & ketentuan, lalu tekan
**Daftar & Verifikasi Email**.

**Narasi:**

> "Formulir pendaftaran dibagi menjadi dua bagian: **data diri** dan **data
> akun**.
>
> Di data diri ada nama lengkap, tanggal lahir, dan alamat. Di data akun ada
> username, **email yang wajib diisi**, nomor HP, kata sandi, dan konfirmasi kata
> sandi.
>
> Email wajib karena nantinya dipakai untuk verifikasi akun dan pemulihan akses.
> Username punya aturan 4 sampai 20 karakter, hanya huruf, angka, dan garis
> bawah. Nomor HP harus 10 sampai 15 digit.
>
> Pengguna juga harus menyetujui syarat dan ketentuan. Setelah tombol ditekan,
> aplikasi membuat akun dan mengirim kode verifikasi."

**Aksi:** Di layar verifikasi, tunjukkan kotak **Mode demo — tanpa server email**.
Tekan **Isi** untuk mengisi kode otomatis, lalu **Verifikasi & Masuk**.

**Narasi:**

> "Ini layar verifikasi. Kode 6 digit dikirim ke email terdaftar. Karena ini masih
> prototipe dan belum memakai server email, kode ditampilkan di kotak mode demo.
> Pengguna bisa mengetik manual, menekan **Isi** untuk mengisi otomatis, atau
> meminta kode baru lewat **Kirim ulang kode**.
>
> Setelah verifikasi berhasil, akun langsung aktif dan pengguna masuk ke beranda."

### Adegan 4 — Beranda (2:15–3:30)

**Aksi:** Tunjukkan header oranye, sapaan nama, kolom pencarian, dan grid 9
pintasan. Geser perlahan ke bawah.

**Narasi:**

> "Ini beranda. Di bagian atas ada sapaan sesuai nama pengguna dan kolom
> pencarian yang selalu terlihat.
>
> Di bawahnya ada sembilan pintasan utama: **Kependudukan, Perizinan, Kesehatan,
> Pajak, Pengaduan, Layanan Darurat, Berita Daerah, Pemberdayaan Saya,** dan
> **Peta dan Fasilitas**. Semua pintasan langsung mengarah ke bagian yang
> relevan, jadi warga tidak perlu mencari menu berlapis.
>
> Berikutnya **Pencarian Populer**. Tiga kata kunci yang paling sering dicari —
> Persyaratan KTP, Bayar BPHTB, dan Izin Usaha — bisa diklik langsung.
>
> Ada juga dua kartu bantu: **Si KARA**, asisten virtual warga, dan **Cek Fakta
> Daerah** yang terhubung ke kanal PPID untuk informasi resmi.
>
> Banner **Hari Jadi ke-109 Kabupaten Karanganyar** mengarah ke portal resmi.
> Terakhir, **Berita Terbaru** menampilkan dua kabar terkini, dengan tautan
> **Lihat semua** ke tab Berita."

### Adegan 5 — Pencarian (3:30–4:15)

**Aksi:** Tekan kolom pencarian. Ketik **pasar** (atau **KTP**). Tunjukkan hasil
layanan dan berita muncul bersamaan. Buka salah satu hasil, lalu kembali.

**Narasi:**

> "Pencarian di aplikasi ini tidak hanya mencari layanan, tetapi juga berita.
> Saya contohkan dengan kata kunci **pasar**.
>
> Hasilnya langsung terbagi menjadi dua kelompok: **Layanan** dan **Berita**.
> Jadi kalau warga mencari informasi operasi pasar, berita yang relevan ikut
> muncul.
>
> Kalau kata kunci tidak ditemukan, aplikasi memberi saran mencoba kata lain,
> misalnya KTP atau berita. Pengguna tidak dibiarkan di layar kosong."

### Adegan 6 — Layanan (4:15–5:15)

**Aksi:** Buka tab **Layanan**. Tunjukkan chip kategori. Pilih **Perizinan**.
Buka **SIMPEL**, tunjukkan detail, lalu kembali tanpa membuka tautan eksternal.

**Narasi:**

> "Tab **Layanan** adalah katalog layanan digital perangkat daerah. Ada kolom
> pencarian dan filter kategori: Kependudukan, Perizinan, Kesehatan, Pajak &
> Retribusi, Pengaduan, dan Pemerintahan.
>
> Contohnya, saya pilih **Perizinan**. Muncul SIMPEL dari DPMPTSP dan LAREIMUD.
> Jumlah layanan yang tampil juga ikut menyesuaikan filter.
>
> Saat salah satu layanan dibuka, pengguna melihat penjelasan, instansi
> penanggung jawab, kategori, persyaratan, dan prosedur. Tombol **Buka layanan
> resmi** akan mengarahkan ke situs OPD terkait, sehingga proses transaksi tetap
> dilakukan di kanal resmi masing-masing."

### Adegan 7 — Aduan masyarakat (5:15–6:00)

**Aksi:** Dari beranda, tekan pintasan **Pengaduan**. Isi nama, pilih kategori
**Infrastruktur**, isi lokasi, tulis aduan minimal 10 karakter, lalu **Kirim
aduan**. Tunjukkan dialog berhasil.

**Narasi:**

> "Untuk keluhan atau aspirasi, warga bisa masuk ke **Aduan Masyarakat** lewat
> pintasan di beranda.
>
> Formulirnya sederhana: nama pelapor otomatis terisi dari akun, kategori aduan,
> lokasi kejadian, dan isi aduan. Ada juga opsi melampirkan foto; pada versi ini
> tombol lampiran masih menampilkan informasi bahwa fitur tersebut akan hadir di
> versi berikutnya.
>
> Setelah dikirim, muncul konfirmasi bahwa aduan akan diteruskan ke perangkat
> daerah terkait melalui **SAPAMAS GESIT**. Pada prototipe ini, aduan belum
> dikirim ke server, tetapi alur dan validasinya sudah siap untuk dihubungkan ke
> backend."

### Adegan 8 — Layanan Darurat (6:00–6:30)

**Aksi:** Kembali ke beranda, tekan **Layanan Darurat**. Tunjukkan daftar nomor.
Tutup sheet tanpa menekan nomor (atau jelaskan bahwa ketukan membuka dialer).

**Narasi:**

> "Pintasan **Layanan Darurat** membuka daftar nomor penting: 112 untuk darurat
> nasional, 110 kepolisian, 113 pemadam kebakaran, dan 118 ambulans.
>
> Mengetuk salah satu nomor akan membuka aplikasi telepon dengan nomor tersebut
> sudah terisi. Aplikasi tidak melakukan panggilan otomatis, jadi pengguna tetap
> memegang kendali."

### Adegan 9 — Agenda dan Berita (6:30–7:15)

**Aksi:** Buka tab **Agenda**, ketuk satu kartu, tunjukkan detail, tekan
**Ingatkan saya** (muncul snackbar). Lalu buka tab **Berita**, pilih kategori
**Ekonomi**, buka satu berita, lalu kembali.

**Narasi:**

> "Tab **Agenda** menampilkan jadwal kegiatan pemerintah daerah, dikelompokkan
> per bulan. Contohnya Rapat Koordinasi Pimpinan Daerah dan Musrenbang tingkat
> kecamatan.
>
> Saat kartu agenda dibuka, pengguna melihat tanggal, waktu, tempat, dan
> deskripsi kegiatan. Tombol **Ingatkan saya** memberi konfirmasi bahwa agenda
> ditambahkan ke pengingat; pada versi prototipe, pengingat masih berupa
> konfirmasi di aplikasi.
>
> Di tab **Berita**, kabar daerah bisa difilter per kategori: Karanganyar,
> Ekonomi, Prestasi, dan Pemerintahan. Setiap berita punya halaman detail dengan
> isi lengkap, sehingga warga bisa membaca tanpa berpindah aplikasi."

### Adegan 10 — Profil, aksesibilitas, dan penutup (7:15–8:00)

**Aksi:** Buka tab **Profil**. Tunjukkan header akun dan statistik. Buka **Data
akun** (sheet), lalu tutup. Geser **Ukuran teks** sedikit, tunjukkan perubahan,
lalu kembalikan ke 100%. Nyalakan **Mode gelap**, tunjukkan sebentar, lalu
matikan. Terakhir, tunjukkan tombol **Keluar aplikasi**, tetapi jangan diproses.

**Narasi:**

> "Terakhir, tab **Profil**. Di sini pengguna melihat nama, username, email, dan
> ringkasan aktivitas.
>
> Menu **Data akun** menampilkan data yang didaftarkan: nama lengkap, username,
> email, nomor HP, tanggal lahir, dan alamat.
>
> Ada juga akses cepat ke **Perangkat Daerah**, **PPID**, **Portal resmi
> Pemkab**, dan **Pusat bantuan** berisi pertanyaan umum.
>
> Bagian **Aksesibilitas** menyediakan pengatur **ukuran teks** dan **mode
> gelap**. Ini penting agar aplikasi nyaman dipakai warga lintas usia, termasuk
> pengguna yang membutuhkan teks lebih besar.
>
> Dengan demikian, alur lengkapnya sudah kita lihat: warga mendaftar dan
> memverifikasi akun, masuk ke beranda, mencari layanan atau berita, membaca
> agenda, menyampaikan aduan, dan mengakses kanal resmi pemerintah — semuanya
> dari satu aplikasi.
>
> Terima kasih. Saya siap menerima pertanyaan."

---

## D. Versi singkat (±3 menit)

> "Karanganyar Kab adalah aplikasi layanan publik Kabupaten Karanganyar. Satu
> akun untuk semua layanan.
>
> Setelah masuk, warga disambut beranda dengan sembilan pintasan: kependudukan,
> perizinan, kesehatan, pajak, pengaduan, layanan darurat, berita, pemberdayaan,
> dan peta fasilitas. Ada pencarian populer, asisten Si KARA, Cek Fakta Daerah,
> banner Hari Jadi, dan berita terbaru.
>
> Pencarian bisa menemukan layanan sekaligus berita. Di tab Layanan, warga
> memfilter kategori, membuka detail berisi persyaratan dan prosedur, lalu
> diarahkan ke situs resmi OPD.
>
> Warga juga bisa mengirim aduan lewat formulir yang tervalidasi, membuka nomor
> darurat, melihat agenda daerah, membaca berita per kategori, dan mengatur
> ukuran teks atau mode gelap di Profil.
>
> Registrasi memakai email yang wajib diverifikasi dengan kode 6 digit. Pada
> prototipe ini kode ditampilkan di layar karena belum tersambung ke server
> email.
>
> Singkatnya, aplikasi ini menjadi pintu depan layanan Karanganyar: cepat
> ditemukan, mudah dipahami, dan tetap mengarahkan transaksi ke kanal resmi."

---

## E. Antisipasi pertanyaan

**Kenapa email wajib, padahal dulu opsional?**
Email dipakai untuk verifikasi akun dan pemulihan akses. Tanpa email, akun sulit
diverifikasi dan pengguna berisiko kehilangan akses.

**Apakah data layanan dan berita ini real-time?**
Belum. Pada prototipe, data layanan, agenda, dan berita masih statis dan disiapkan
untuk demonstrasi. Struktur data sudah siap untuk dihubungkan ke API resmi.

**Kenapa kode verifikasi muncul di layar?**
Karena prototipe belum memakai server email. Di produksi, kode akan dikirim ke
email dan tidak ditampilkan di aplikasi.

**Apakah aduan benar-benar terkirim ke pemerintah?**
Belum. Formulir dan validasinya sudah berjalan, tetapi pengiriman ke SAPAMAS
GESIT masih memerlukan integrasi backend.

**Apakah aplikasi bisa dipakai tanpa internet?**
Data yang sudah tertanam di aplikasi tetap tampil. Namun tautan ke situs OPD,
peta, dan panggilan telepon memerlukan koneksi atau aplikasi pendukung.

**Kenapa login memakai username atau email, bukan NIK?**
Aplikasi ini memakai akun aplikasi, bukan identitas kependudukan. NIK tetap
digunakan di layanan Disdukcapil melalui kanal resminya.

**Apa bedanya dengan SAKTI?**
Aplikasi ini berperan sebagai pintu depan dan etalase informasi. Untuk transaksi
yang memerlukan akun tunggal pemerintah, pengguna diarahkan ke SAKTI atau situs
OPD terkait.

**Apakah Si KARA sudah chatbot sungguhan?**
Belum. Pada versi ini Si KARA berupa panel bantuan dengan pintasan ke pencarian,
aduan, dan portal. Pengembangan berikutnya dapat menghubungkannya ke model
percakapan dan basis pengetahuan resmi.

**Apakah data akun tersimpan di server?**
Untuk prototipe, akun tersimpan secara lokal di perangkat. Akun akan hilang jika
data aplikasi dihapus atau aplikasi dipasang ulang.

**Kenapa hanya ada lima tab?**
Lima tab ini adalah alur utama warga: Beranda, Layanan, Agenda, Berita, dan
Profil. Fitur lain seperti aduan, darurat, portal, dan peta dibuka dari pintasan
agar navigasi tetap ringkas.

---

## F. Kalimat cadangan

**Pembuka alternatif:**

> "Bapak/Ibu, bayangkan warga Karanganyar ingin mengurus KTP, mencari jadwal
> Musrenbang, dan menyampaikan keluhan jalan rusak. Dulu semuanya tersebar di
> banyak kanal. Aplikasi ini mencoba menyatukannya dalam satu alur yang sederhana."

**Penutup alternatif:**

> "Yang kami tunjukkan hari ini adalah fondasi: alur pengguna, tampilan, dan
> struktur data. Langkah berikutnya adalah integrasi dengan SAKTI, SAPAMAS GESIT,
> serta kanal resmi perangkat daerah, sehingga aplikasi ini tidak berhenti sebagai
> etalase, tetapi menjadi pintu masuk layanan yang benar-benar terhubung."

**Jika demo terburu-buru:**

> "Kita lewati detail teknisnya. Intinya, seluruh perjalanan warga — dari daftar,
> cari layanan, baca informasi, sampai menyampaikan aduan — sudah bisa
> ditunjukkan dalam satu aplikasi."
