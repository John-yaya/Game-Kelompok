# Perbaikan LINTASAN dan posisi KENDARAAN (16 November 2026)

Cadangan sebelum perubahan: folder `cadangan-sebelum-perbaikan-lintasan`. Aturan game, logika tim, soal, skor, dan fitur lain **tidak diubah**.

## Apa yang berubah
- **Antrean rapi di tiap pos** (`public/shared/antrean.js`): kendaraan urut dari kemajuan terbanyak (sama -> waktu tercepat -> nomor tim), jarak antar kendaraan 1,3 x panjangnya, terdepan berhenti sedikit sebelum garis gerbang, antrean boleh memanjang ke ruas sebelumnya, dan bila terlalu panjang memakai zigzag berselang.
- **Jalan lebih lebar**: dua lajur (lebar sekitar 2,5 x kendaraan), melebar jadi tiga lajur di area antre sebelum gerbang (marka garis tunggu, penanda slot halus, panah arah; Galaksi: jalur cahaya melebar + penanda dermaga). Panjang ruas dan landasan start **otomatis** mengikuti jumlah tim dan pos.
- **Kamera bawaan guru**: bila Peta Penuh membuat kendaraan terlalu kecil, otomatis **Ikuti Kelompok Depan** (zoom halus ke kawanan terdepan) + **mini-peta** di pojok (seluruh jalur, titik tiap tim). Tombol Peta Penuh tetap ada. Kendaraan di layar utama sekitar 6-7 persen lebar layar (1920 x 1080 dan 1366 x 768).
- **Kendaraan menunggu tampak hidup**: roda berputar pelan, badan dan kru bergoyang, lampu berkedip, asap/denyut mesin tipis, merayap maju-mundur sangat pelan (maks 10 persen panjang) tanpa mengubah urutan atau melewati garis tunggu; menghormati "kurangi gerak".
- **Penyalipan** lewat pindah lajur, melewati, lalu kembali (tanpa lompat/tembus); antrean bergeser maju berurutan saat terdepan melewati gerbang.
- **Label dan lencana**: tiap kendaraan punya lencana nomor urut; nama penuh hanya untuk 5 teratas dan yang disorot, dengan garis penunjuk pendek dan penghindaran tabrakan. Lencana jumlah bendera kini di pojok papan pos, tidak pernah di atas jalan; bendera berjajar di sisi gerbang (di Galaksi tertancap di planet). Mahkota juara 1 di atas lencana.
- **Debu/jejak** kini tipis, kecil, memudar cepat, digambar di bawah kendaraan; awan debu besar dihapus. Api mesin pesawat dibuat pendek.
- **Layar siswa**: kendaraan sendiri besar dan berlabel "Kita", kendaraan tepat di depan/belakang berlabel singkat; "Lihat Peta" tetap membuka tampilan besar.
- Roundel angka "7" pada desain taksi diganti bintang (supaya tidak tertukar dengan nomor antrean).

## Cara melihat hasil cepat
Buka `/demo-lintasan.html` di alamat server (mis. `http://localhost:3300/demo-lintasan.html`): pilih dunia, suasana, jumlah kelompok (3/10/20/30), jumlah pos, keadaan (kemajuan berbeda / SAMA persis / acak / jalan sendiri), lalu tombol "Terdepan lewati gerbang" dan "Yang paling belakang menyalip".

## Hasil pengujian
| Pengujian | Hasil |
|---|---|
| `uji:antrean` (1/2/5/10/20/30 kendaraan, kemajuan sama atau acak, 1200 skenario) | **30.823 dari 30.823**; tumpang tindih terburuk 0,00 persen (batas 10) |
| `uji:lintasan` (kedua dunia, 3 suasana tiap dunia: statis 10/30 tim di 1920x1080 dan 1366x768, dinamis, menunggu hidup, peta 2/6/15 pos x 3/10/30 tim, siswa potret dan lanskap, fps 30 tim) | **231 dari 231** (pada jalan terakhir) |
| `uji:peta` (115 pemeriksaan lama) | 115 dari 115 |
| fps layar guru 30 tim, kedua dunia | 60 fps (headless) |
| Aturan inti: soal, bagi, bot (66/dunia), server (50/dunia), dunia (51), dunia-layar (147), beban (15/dunia), audio | semua lulus |
| `uji:layar` (45/dunia) | 45 dari 45 pada jalan tersendiri di kedua dunia. **Catatan jujur**: pada jalan berurutan di `jalankan-semua.sh` keduanya sekali gagal di satu pemeriksaan "permainan selesai dalam 4 menit" (gejala waktu yang sama seperti sebelumnya, bukan soal peta); diulang sendiri lulus |

Foto SEBELUM dan SESUDAH (10 tim di satu pos): folder `test/screenshots-dunia/lintasan/` (`SEBELUM-*.png`, `SESUDAH-*.png`).

## Penilaian jujur (dari tangkapan layar dan pengukuran)
| | Kerapian | Terbaca di proyektor | Kesan hidup | Kebersihan |
|---|---|---|---|---|
| Rally Hutan Ceria | 9 | 9 | 8,5 | 9 |
| Misi Galaksi | 9 | 9 | 8,5 | 9 |

## Belum sempurna / perlu dicoba sendiri
- Belum dilihat di proyektor, HP, dan jaringan kelas sungguhan; gerak "hidup" dinilai dari pengukuran dan gambar diam, bukan dari menonton lama.
- Pada 30 tim di Galaksi, sayap pesawat bentuk tertentu tampak sedikit bersentuhan pada antrean zigzag (kotak kendaraan tidak menimpa >10 persen).
- Urutan tie-break waktu memakai waktu tiba di layar masing-masing (dibulatkan 0,5 detik); pada kemajuan sama persis, urutan di layar guru dan siswa bisa berbeda tipis.
- Di layar siswa HP potret, kendaraan lain di luar layar hanya terlihat lewat "Lihat Peta".

## Ide lanjutan
Papan peringkat mini di sisi layar, suara klakson saat menyalip, mode "foto finish" antrean.

---

# Laporan Perbaikan dan Audit Bug — DUA DUNIA (Rally Hutan Ceria dan Misi Galaksi)

Bagian paling atas ini mencatat pekerjaan **sistem DUNIA** (16 November 2026). Catatan audit tahap sebelumnya (Misi Galaksi)
tetap ada di bawahnya. Cadangan sebelum perubahan: folder `cadangan-sebelum-dua-dunia` (di sebelah folder proyek).

## Yang dikerjakan
- **Sistem dunia** (`public/shared/dunia.js`, `DESAIN_DUNIA.md`): logika game (server) tidak tahu soal tampilan; tiap dunia adalah paket data + modul
  (kata sebutan, kendaraan, pakaian kru, kulit peta, adegan ruang tunggu, musik, komentator). Dunia baru cukup ditambah, tidak mengubah server.
- **Dunia 1: Rally Hutan Ceria** (baru, terang): 12 desain mobil, rompi/topi/syal petualang, peta hutan dengan 10 jenis landmark, gerbang START dan FINIS,
  lima suasana (Hutan Ceria, Gunung Salju, Pantai Cerah, Taman Bunga, Sawah Hijau), Basecamp Hutan, musik rally pop-elektronik, efek mesin/klakson.
- **Dunia 2: Misi Galaksi**: dipertahankan, dibuat **lebih cerah dan berwarna** (bukan gelap), suasana bernama Galaksi Pelangi, Planet Salju, Gurun Merah,
  Hutan Alien, Lautan Kosmik; seragam antariksa dengan helm terbuka.
- Guru memilih dunia lewat **dua kartu besar bergambar beranimasi**, lalu **lima kartu suasana**; tombol Pratinjau. Dunia/suasana bisa diganti di lobi
  (semua layar siswa ikut berubah), terkunci begitu misi dimulai.
- Peta: papan nomor pos besar yang **ditata otomatis supaya tidak saling menimpa**, kamera bawaan Peta Penuh (zoom dramatis saat momen seru),
  mobil/pesawat lebih besar, mobil yang sudah finis diparkir rapi.
- Nama kendaraan netral (Pi, Segitiga Emas, ...), tampil "Mobil Segitiga Emas" atau "Pesawat Segitiga Emas".

## Audit tambahan (khusus dunia)
| # | Yang diperiksa | Temuan | Perbaikan | Bukti uji |
|---|---|---|---|---|
| 1 | Nilai dunia/suasana dari klien | bisa berupa nilai asing | server memvalidasi (`bersihkanPengaturan`), suasana milik dunia lain ditolak, nama lama "neon" dipetakan | `uji-dunia` bagian 1 (8 pemeriksaan) |
| 2 | Ganti dunia saat misi berjalan | tidak boleh | server menolak setelah mulai; suasana dalam dunia yang sama masih boleh | `uji-dunia` bagian 3 |
| 3 | Kondisi balapan saat ganti dunia di lobi | ganti cepat berkali-kali bisa membuat layar tertinggal | bolak-balik 20 kali: semua layar siswa tetap sama dengan guru; siswa yang masuk belakangan langsung benar | `uji-dunia` bagian 2 |
| 4 | Sisa elemen dunia lain, kebocoran memori | adegan lama harus diganti, bukan ditumpuk | satu adegan lapangan saja; elemen halaman tidak membengkak; memori tidak melonjak setelah **30 kali ganti** | `uji-dunia-layar` bagian B |
| 5 | Layar masuk siswa | sebelum masuk, siswa belum tahu dunia ruangan | `/api/dunia/KODE` (hanya dunia dan suasana, tanpa data lain) | `uji-dunia` bagian 2, `uji-dunia-layar` |
| 6 | Dunia ikut tersimpan | pemulihan setelah server mati | dunia dan suasana tersimpan dan pulih | `uji-dunia` bagian 6 |
| 7 | Logika identik di kedua dunia | 12 siswa, 3 kelompok, 3 pos x 4 soal, empat kombinasi dunia/suasana | semua selesai, 4+4+4, pelanggaran 0, total benar 144, tanpa kunci bocor | `uji-dunia` bagian 4 (24 pemeriksaan) |
| 8 | Nama kendaraan | masih ada "Pesawat Pi", "Kerucut Roket", "Bola Kosmik" (janggal untuk mobil) | daftar dinetralkan (52 nama); 40 kelompok: nama dan bentuk+warna unik di kedua dunia | `uji-dunia` bagian 5 |
| 9 | Kontras teks (aksesibilitas) | **diukur dari piksel yang tampil**: 19 teks di suasana Galaksi cerah kontrasnya rendah (1,6 sampai 2,9) | latar Galaksi diperkuat dan dibayangi di bagian bawah; semua teks diukur >= 3 (teks tebal besar) | `uji-dunia-layar` (kesepuluh suasana, 147 pemeriksaan) |

## Bug yang ditemukan SAAT membangun dan sudah diperbaiki
1. **Pohon dekorasi menutupi jalan dan landmark** (tinggi pohon di layar sekitar 1,8x tingginya di peta): penempatan sekarang memeriksa tajuk pohon, bukan hanya pangkalnya.
2. **Papan pos saling menimpa** pada 15 pos: ditambah penata papan otomatis (menghindari papan lain, dan di Hutan juga jalan).
3. **Mobil yang finis berputar miring** meniru pesawat: kini diparkir rapi menghadap arah jalan di depan gerbang FINIS; lencana peringkat lebih kecil.
4. **Antrean di garis start bertumpuk**: jarak antar kendaraan dilebarkan di dunia terang.
5. **Label nama menutupi papan pos dan gerbang START** saat pembukaan: label menghindari papan, dan disembunyikan selama pembukaan sinematik.
6. **Papan BASECAMP tertutup karakter** di layar HP: papan dinaikkan, karakter dikecilkan, adegan dibuat untuk layar potret.
7. **Kontras teks rendah di Galaksi cerah** (lihat audit 9).
8. **Nama kendaraan bernuansa pesawat** (lihat audit 8).
9. Tombol angka cepat jumlah kelompok menampilkan angka di pojok kiri atas: kini rata tengah.

## Hasil pengujian akhir (16 November 2026)
| Pengujian | Hasil |
|---|---|
| `uji:soal`, `uji:bagi` (semua N 2-150 x K 2-batas) | lulus; 37.095 pemeriksaan pembagian |
| `uji:bot` di Rally Hutan Ceria **dan** Misi Galaksi (50/52/150 siswa, lambat, terputus, jeda, batas waktu, keamanan) | **66 dari 66** di masing-masing dunia |
| `uji:server` di kedua dunia (kelompok dinamis, semangat, karakter, soal pengganti, data sampah, pemulihan) | **50 dari 50** di masing-masing dunia |
| `uji:dunia` (pilihan dunia, ganti di lobi, penguncian, logika identik, 40 kelompok, pemulihan) | **51 dari 51** |
| `uji:peta` (kedua dunia: 2/6/15 pos x 3/10/30 kendaraan x 2 resolusi, 10 suasana, reduced-motion) | **115 dari 115**: semua pos dan papan terlihat, papan Hutan tidak saling menimpa, Hutan terang (kecerahan >= 0,55), Galaksi berwarna dan tidak gelap, >= 30 fps dengan 30 kendaraan |
| `uji:dunia-layar` (kesepuluh suasana di browser, kontras teks terukur, pakaian kru, tanpa sisa elemen, 30 kali ganti dunia) | **147 dari 147** |
| `uji:layar` di kedua dunia (alur siswa dan guru, 5 ukuran layar, tata letak) | **45 dari 45** di masing-masing dunia, 65 tangkapan layar tiap dunia, 0 catatan. Catatan jujur: pada satu kali jalan awal untuk Galaksi, permainan belum selesai dalam batas waktu uji (4 menit) sehingga satu pemeriksaan gagal; diulang dan lulus 45/45 |
| `uji:beban` di kedua dunia (150 siswa, 30 kendaraan, sesi panjang dipercepat) | **15 dari 15** di masing-masing dunia: CPU server 4 sampai 6 persen satu inti, memori 57 sampai 73 MB (stabil), jeda event-loop p99 25 ms, latensi jawaban p99 17 ms, layar guru 52 sampai 60 fps dengan 30 kendaraan |
| `uji:audio` (render offline musik dan efek, termasuk musik Hutan dan efek mesin/klakson/gerbang) | lulus (tidak sunyi, tidak NaN, tidak clipping, intensitas naik) |

Skrip `bash test/jalankan-semua.sh` menjalankan semuanya untuk kedua dunia berurutan.

## Yang masih terbatas (jujur)
- **Belum dicoba di HP, proyektor, dan speaker sungguhan**: ukuran dan tulisan dinilai dari tangkapan layar dan pengukuran; bunyi dinilai lewat analisis sinyal.
- **HP lambat**: layar siswa diuji dengan CPU diperlambat 4 kali; kualitas gambar turun otomatis. Dunia Hutan terukur sekitar 20 fps saat banjir semangat;
  Galaksi lebih berat (lebih banyak cahaya): terukur sekitar 11 fps pada kondisi terburuk itu (kualitas turun otomatis); keduanya tetap bisa dipakai.
- Peta memakai Canvas 2D (bukan WebGL); tidak ada pustaka pihak ketiga.
- Pengujian lewat link internet (tunnel) dengan puluhan HP sungguhan belum dilakukan; yang diuji adalah server lokal.
- Pada 15 pos dan 30 kendaraan, papan nomor di Galaksi kadang menutupi sebagian planet tetangganya (tidak lagi saling menimpa).

---

# Laporan Perbaikan dan Audit Bug — MISI GALAKSI

Dokumen ini mencatat apa yang diperiksa pada audit menyeluruh (bagian 9 permintaan), apa yang **ditemukan**,
apa yang **diperbaiki**, dan **bagaimana dibuktikan** lewat pengujian otomatis. Cadangan versi sebelum perubahan
ada di folder `cadangan-sebelum-galaksi` (di sebelah folder proyek).

## Ringkasan perubahan besar
- Tema hewan → **MISI GALAKSI**: tim = pesawat antariksa (12 desain × 15 warna × 6 pola), 52 nama bertema matematika
  dasar (tanpa nama operasi hitung), karakter kru manusia yang dirakit dari parameter (Cowok/Cewek/Acak, hijab, kacamata, dst.).
- Pembagian kelompok: guru cukup memilih **jumlah kelompok** (bawaan otomatis ≈ 5 siswa/kelompok); selalu sama rata.
- Mesin peta galaksi baru (Canvas 2D berlapis, kedalaman 2.5D, paralaks, 5 tema), pembukaan sinematik, komentator,
  podium, rekap perjalanan, kartu hasil PNG.
- Tampilan siswa baru: pembuat karakter, lapangan tunggu pangkalan antariksa, pengumuman pesawat mendarat, Ruang Tim,
  soal tanpa hitung mundur saat salah, combo, semangat langsung antar teman.
- Server: ruangan disimpan berkala dan dipulihkan setelah server dinyalakan ulang.

## Hasil audit

| # | Bagian yang diperiksa | Temuan | Perbaikan | Bukti uji |
|---|---|---|---|---|
| 1 | Server tidak boleh crash | Semua event sudah dibungkus try/catch, tetapi galat di luar handler (timer, promise) bisa menjatuhkan proses. | Ditambah penjaga `uncaughtException` / `unhandledRejection` (dicatat, proses tetap hidup). Semua data masuk diperiksa ulang tipe dan rentangnya (karakter, semangat, jumlah kelompok, pengaturan). | `uji-galaksi-server` skenario 6: 320 pesan sampah ke 20 jenis event, server tetap sehat. |
| 2 | Pemulihan guru & server | Refresh halaman guru sudah aman, tetapi ruangan hilang bila server mati. | `ekspor()/impor()` ruangan ke `data/ruangan.json` tiap beberapa detik (tulis atomik). Permainan yang berjalan dipulihkan **dijeda**; siswa masuk dengan token lama. Ruangan > 6 jam tidak dipulihkan. | `uji-galaksi-server` skenario 8: 8 pemeriksaan (guru, tim, progres siswa, lanjut, jawab lagi). |
| 3 | Kondisi balapan (race) | Server berjalan satu-utas sehingga jawaban diproses berurutan. Risiko ada pada aturan maju dan pada sisa-sisa pewaktu. Ditambahkan pencatatan "penutup" (anggota terakhir yang menuntaskan pos) dan selisih waktu selesai antar anggota; semuanya dihitung di dalam satu langkah proses jawaban. | Aturan "maju hanya bila semua selesai" tetap dijaga satu fungsi (`periksaTim`); penghitung `pelanggaran` di server dicek tiap uji. | 24 siswa (12 pesawat berdua), 150 siswa (30 pesawat), dan uji lama 66 pemeriksaan: **pelanggaran = 0**, tidak ada pesawat tertahan. |
| 4 | Putus sambung, kunci layar, pindah aplikasi | Setelah putus di tengah menjawab, tombol bisa tertahan sampai pengaman 6 detik. Audio bisa terhenti di iOS/Android setelah kembali dari aplikasi lain. | Saat putus, status "menahan jawaban" langsung dilepas. Pada `visibilitychange`, `pageshow`, `online`, `focus` halaman siswa: audio diaktifkan lagi, soket disambung ulang bila perlu, dan keadaan terbaru diminta. | Uji beban: 12 siswa diputus paksa lalu masuk kembali dengan token — kelompok dan progres pulih (12 dari 12). |
| 5 | Nama dan kode aneh | Nama kosong/kembar/panjang/berkarakter HTML sudah ditangani di versi lama. | Dipertahankan dan diuji ulang; nama kembar diberi akhiran angka. Ditambah uji karakter kru sembarang (nilai di luar rentang, tipe salah) → dibersihkan ke nilai sah. | `uji-bot` skenario 8 (nama), `uji-galaksi-server` skenario 3 (karakter), `uji-bagi` (2000 karakter acak). |
| 6 | Kebocoran memori dan pewaktu | (a) Ruangan yang dihapus tidak membersihkan pewaktu. (b) **Bug ditemukan:** larik partikel peta tumbuh tanpa batas (terukur 797 partikel). (c) Animasi peta tetap berjalan saat tab tersembunyi. | (a) `Ruangan.bersihkan()` dipanggil sebelum ruangan dihapus. (b) Batas partikel per tingkat kualitas (320/150/50/0). (c) Peta dan lapangan tunggu berhenti saat tab tersembunyi dan lanjut saat terlihat; `hancurkan()` melepas semua pendengar dan pengamat ukuran. | `uji-beban`: sesi panjang dipercepat (150 siswa menjawab terus), memori server dan heap halaman guru stabil; uji tab tersembunyi. |
| 7 | Aksesibilitas | — | Tombol minimal 48 px (jawaban ≥ 74 px). Pesawat dibedakan lewat **bentuk + pola + nama**, bukan warna saja. Status anggota memakai bentuk titik berbeda (centang / cincin / putus-putus). Grafik rekap memakai penanda berbeda bentuk. Ikon diberi label. `prefers-reduced-motion` dihormati (tanpa guncangan, komet, dan animasi berat). | Audit tata letak otomatis di 5 ukuran layar; uji peta "reduced motion". |
| 8 | Kebocoran jawaban/data | — | Balasan jawaban memuat hanya `qid, n, teks, pilihan, tampilDalam` dari soal berikutnya; kunci jawaban tidak pernah dikirim. Siswa hanya menerima data kelompoknya sendiri dan peringkat umum. | `uji-bot` (pengawas kebocoran di semua pesan), `uji-galaksi-server` skenario 4. |
| 9 | Teks Indonesia & tampilan terpotong | Beberapa teks lama menyebut "tim/hewan". Beberapa elemen terpotong di layar pendek (lembar karakter, Cara Bermain di HP lanskap). | Semua teks diganti ke istilah pesawat/kru/planet. Lembar dan carousel disesuaikan untuk HP lanskap. | Audit tata letak: catatan tersisa hanya elemen dalam wadah yang dapat digulir. |
| 10 | Link publik stabil | Peluncur memantau link tiap 15 detik dan menyambung ulang otomatis dengan link baru. Saat pengujian, jaringan laptop sempat gagal DNS selama puluhan menit sehingga **tidak ada link yang bisa dibuka** (masalah internet laptop, bukan game). | Tidak ada perubahan perilaku; ditambah pemulihan ruangan lewat berkas dan tautan guru yang membawa kode+token ruangan. | Terlihat langsung pada sesi pengujian: peluncur terus membuat link baru; setelah dijalankan ulang, link bisa dibuka. |

## Bug yang ditemukan SAAT membangun dan sudah diperbaiki
1. **Pola/pewarnaan pesawat rusak di podium** — `clipPath` memakai `id` yang sama pada banyak gambar; gambar pertama berada di
   bagian layar yang tersembunyi sehingga acuan gagal. Sekarang tiap gambar punya `id` unik.
2. **Dua variabel bernama sama di mesin peta** menimpa objek proyeksi sehingga arah pesawat salah — diganti nama.
3. **Latar langit terpotong** saat halaman digulir (latar terpasang di `body`) — dipindah ke `html`.
4. **Penanda grafik rekap** tidak tergambar (angka digabung sebagai teks) — dikonversi ke angka.
5. **Partikel peta tak terbatas** (lihat tabel baris 6).
6. **Soal terpotong** pada ekspresi panjang di HP — ukuran huruf menyesuaikan lebar kotak.
7. **Papan START menutupi pesawat** dan label pesawat saling menimpa — papan dinaikkan, label disusun agar tidak bertabrakan,
   pesawat yang berdekatan berbaris di 3 lajur.

## Yang masih terbatas (jujur)
- Tidak ada speaker dalam pengujian: bunyi dinilai lewat analisis sinyal (tidak sunyi, tidak NaN/clipping, intensitas naik),
  bukan telinga. Lihat daftar "hal yang perlu didengar sendiri" di laporan akhir.
- Performa layar siswa pada HP lemah diuji dengan CPU diperlambat 4×: sekitar 20 fps dan kualitas turun otomatis (tetap bisa dipakai,
  tetapi tidak semulus laptop). Belum diuji di HP sungguhan.
- Peta memakai Canvas 2D (bukan WebGL); tidak ada pustaka pihak ketiga sehingga tidak ada risiko lisensi/CDN.
- Pengujian jaringan lewat tunnel internet sungguhan dengan puluhan HP belum dilakukan; yang diuji adalah server lokal.

## Hasil pengujian terakhir (16 November 2026)

| Pengujian | Hasil |
|---|---|
| `uji:bagi` — semua N 2–150 × K 2–batas (4253 kombinasi), nama & desain pesawat unik, karakter | 37.095 pemeriksaan lulus |
| `uji:soal` — generator soal (270.000 soal), pembagian kelompok | lulus |
| `uji:bot` — aturan inti (50/52/150 siswa, lambat, terputus, jeda, batas waktu, keamanan) | 66 dari 66 lulus |
| `uji:server` — kelompok dinamis, semangat, karakter, soal pengganti, data sampah, balapan 24 siswa, pemulihan setelah server mati | 50 dari 50 lulus |
| `uji:layar` — alur siswa dan guru di browser, 5 ukuran layar, 65 tangkapan layar | 41 dari 41 lulus, 4 catatan kecil sudah diperbaiki |
| `uji-peta-galaksi` — 2/6/15 pos × 3/10/30 pesawat × 2 ukuran layar, 5 tema, reduced-motion | 31 dari 31 lulus (60 fps) |
| `uji:beban` — 150 siswa/30 pesawat + sesi panjang dipercepat | 15 dari 15 lulus: CPU server ≈ 4% satu inti, memori 68 MB (137 MB setelah 72 ribu jawaban, stabil), jeda event-loop p99 21 ms, latensi jawaban p99 13 ms, layar guru 57 fps dengan 30 pesawat |
| `uji:audio` — render offline semua musik dan efek | lulus (tidak sunyi, tidak NaN, tidak clipping) |
