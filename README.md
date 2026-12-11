# DUA DUNIA: RALLY HUTAN CERIA dan MISI GALAKSI

Game kuis matematika **kelompok lawan kelompok**. Setiap kelompok adalah **satu kendaraan**, dan anggotanya adalah
**kru** kendaraan itu. Kendaraan melewati serangkaian **pos** di sebuah **jalur yang berkelok**. Di tiap pos,
**semua kru** harus menyelesaikan soalnya masing-masing. Kendaraan baru boleh lanjut ke pos berikutnya kalau
**kru terakhir** sudah selesai. Jadi anak-anak saling menyemangati. Kendaraan yang lebih dulu masuk **FINIS**
menjadi juara 1.

Guru memilih **dunia** di layar Pengaturan (dua kartu besar bergambar):

| | **Rally Hutan Ceria** | **Misi Galaksi** |
|---|---|---|
| Suasana tampilan | terang, bersih, putih dan cerah | luar angkasa berwarna-warni yang cerah |
| Kendaraan | **mobil** (12 desain) | **pesawat antariksa** (12 desain) |
| Pakaian kru | rompi, topi, dan syal petualang | seragam antariksa dengan helm terbuka |
| Pos | landmark hutan (gerbang kayu, jembatan, pondok, air terjun, menara pandang, ...) | planet dan stasiun antariksa |
| START / FINIS | gerbang start berbalon / gerbang kotak-kotak raksasa | landasan peluncuran / portal bercahaya |
| Ruang tunggu | **Basecamp Hutan** | **Pangkalan Antariksa** |
| Lima suasana | Hutan Ceria, Gunung Salju, Pantai Cerah, Taman Bunga, Sawah Hijau | Galaksi Pelangi, Planet Salju, Gurun Merah, Hutan Alien, Lautan Kosmik |

**Aturan permainan, pembagian kelompok, dan semua fitur lain SAMA di kedua dunia.** Dunia dan suasana bisa diganti di
lobi sebelum misi dimulai (layar semua siswa ikut berganti), lalu dikunci begitu misi dimulai.

- **Halaman guru**: dibuka otomatis di laptop (bisa di-share lewat Zoom/Meet atau proyektor).
- **Halaman siswa**: dibuka murid dari **HP, tablet, atau laptop di mana saja** lewat satu link.
- Tidak perlu login, tidak perlu database, murid **tidak harus satu WiFi** dengan guru.
- Semua gambar (karakter, mobil, pesawat, landmark, planet, ikon, efek) dan semua musik/suara dibuat lewat kode (SVG, CSS, Canvas,
  Web Audio). Tidak ada file gambar atau musik yang diunduh, dan tidak ada pustaka pihak ketiga untuk tampilan.

---

## 1. Menjalankan dengan SATU KLIK

### Windows
Klik dua kali **`MULAI.bat`**.

### Mac
Klik dua kali **`MULAI.command`**.
Kalau pertama kali macOS menolak: buka **Terminal**, ketik `chmod +x ` (ada spasi di belakangnya), seret berkas
`MULAI.command` ke jendela Terminal, lalu tekan Enter. Setelah itu klik dua kali seperti biasa.
(Atau jalankan: `bash MULAI.command`.)

### Atau lewat perintah
```bash
npm install     # sekali saja (butuh internet)
npm start       # menjalankan semuanya
```

**Yang dilakukan peluncur secara otomatis:**
1. Menyalakan server game.
2. Membuat **link internet https** lewat *Cloudflare Quick Tunnel* (gratis, tanpa akun, tanpa mengatur router).
3. Mencegah laptop tidur selama game berjalan.
4. Membuka halaman guru di browser dengan link yang sedang aktif.

Dibutuhkan **Node.js** (unduh versi LTS dari <https://nodejs.org>, pasang sekali). Pertama kali dijalankan,
program `cloudflared` (sekitar 30 MB) diunduh otomatis lewat `npm install`.
Setelah 10–30 detik muncul tulisan seperti ini di jendela hitam:

```
  ONLINE! Murid bisa ikut dari mana saja lewat link ini:

      https://contoh-acak-nama.trycloudflare.com/play
```

> ⚠ **Jangan tutup jendela hitam itu** selama permainan. Menutupnya menghentikan game.

---

## 2. Cara cepat mencoba sendiri (tanpa kelas)

1. Jalankan peluncur (bagian 1). Halaman guru terbuka. Atur kelompok/pos seperlunya, klik **Buat Ruangan**.
2. Buka **beberapa tab** browser (atau HP, atau jendela penyamaran) ke link siswa yang tertulis di halaman guru
   (`.../play?kode=KODE`). Di setiap tab isi nama yang berbeda dan pilih karakter. Cukup **2 tab** untuk memulai
   (minimal 2 siswa), 4–6 tab sudah terasa seperti kelas kecil.
3. Di halaman guru klik **Bagi Kelompok**, lalu **Mulai Misi**. Lihat pembukaan sinematik, lalu balapan.
4. Mau melihat banyak pesawat tanpa banyak tab? Jalankan peragaan bot dari folder proyek:
   ```bash
   node test/lihat-guru.js      # layar guru dengan 14 siswa bot + tangkapan layar
   node test/lihat-siswa.js     # layar siswa dengan 10 teman bot + tangkapan layar
   ```
   Tangkapan layar tersimpan di `test/screenshots-galaksi/`.
5. Mau melihat **banyak kelompok menumpuk di satu pos** tanpa membuat ruangan? Setelah peluncur menyala, buka
   `http://localhost:3300/demo-lintasan.html`. Pilih dunia, suasana, jumlah kelompok (3/10/20/30), jumlah pos, lalu keadaan
   (kemajuan berbeda, kemajuan SAMA persis, acak, atau jalan sendiri). Tombol **Terdepan lewati gerbang** dan
   **Yang paling belakang menyalip** memperlihatkan antrean bergeser dan penyalipan. Tombol kamera: **Ikuti Kelompok Depan** / **Peta Penuh**.

---

## 3. Cara membagikan link ke murid

Di halaman guru (layar **Lobby**) ada **kode ruangan** yang besar, **QR code**, dan link siswa dengan tombol
**Salin link**. Link yang disalin sudah berisi kode ruangan, jadi murid **cukup mengisi nama**.

- **WhatsApp / Telegram**: klik *Salin link*, tempel ke grup kelas.
- **Zoom / Google Meet**: tempel link di kolom chat, atau *share screen* halaman guru supaya murid melihat QR dan kodenya.
- **Google Classroom**: tempel link di pengumuman atau tugas.
- **Di kelas**: tampilkan QR di proyektor, murid scan dengan kamera HP.

### Lencana di halaman guru
- **● Online ✓**: link internet aktif, murid dari mana saja bisa masuk.
- **● Menyambung ulang…** atau **⚠ Link internet putus**: peluncur sedang menyambung ulang otomatis (lihat bagian 5).
- **● Mode WiFi sekolah**: link internet gagal dibuat, hanya murid di WiFi yang sama yang bisa masuk (lihat bagian 6).

---

## 4. Alur bermain

**Guru**
1. Layar **Pengaturan**: pilih **Berapa kelompok?** (bawaan "Otomatis": sekitar 5 siswa per kelompok), jumlah pos,
   soal per pos, tingkat kesulitan (**Mudah / Sedang / Sulit / Naik bertahap**), jenis soal (+ − × ÷), dan **dunia
   permainan** (2 kartu dunia bergambar, lalu 5 kartu suasana bergambar untuk dunia itu; ada tombol **Pratinjau**). Pengaturan lain (jeda salah, batas waktu, per pos,
   "ukuran kelompok ideal", suara) ada di **Pengaturan lanjutan**. Klik **Buat Ruangan**.
2. Layar **Lobby**: kru yang masuk tampil sebagai chip. Di atasnya ada pratinjau langsung, misalnya
   "**11 siswa → 2 kelompok: 6 + 5**", dengan tombol **−/+** untuk jumlah kelompok. Bila pilihan kurang ideal muncul
   saran kecil (tidak memaksa) dengan tombol **Pakai saran**. Klik **Bagi Kelompok** (boleh berkali-kali untuk
   mengacak ulang), lalu **Mulai Misi**.
   Kelompok selalu sama rata (selisih paling banyak 1 orang), minimal 2 kelompok, dan butuh minimal 2 siswa.
   Bila ada siswa masuk/keluar setelah dibagi, kelompok diseimbangkan otomatis dengan perpindahan sesedikit mungkin
   (siswa yang dipindah diberi tahu lewat animasi). Kelompok terkunci begitu permainan dimulai.
3. **Pembukaan sinematik** (bisa dilewati): kamera menyapu jalur dari FINIS ke START, tiap pesawat diperkenalkan
   (nama, desain, kru), lalu hitung mundur 3-2-1 dan **LEPAS LANDAS!** Durasinya otomatis dipersingkat bila pesawatnya banyak.
4. Layar **Balapan**: peta galaksi memenuhi layar. Tombol **Ikuti Pemimpin** / **Peta Penuh** mengganti kamera.
   Di kanan ada **papan skor** 5 teratas, di bawah ada **komentator** ("Segitiga Emas menyalip ke posisi 1!").
   Di atas: timer, **Jeda/Lanjut**, **Akhiri**, **Layar penuh**, dan menu **⋯** (Lewati anggota, daftar semua
   pesawat, ganti tema, suara).
5. **Podium**: 3 besar dengan kru juara, penghargaan, **rekap perjalanan** (grafik + tabel), **Foto Finish** bila
   dua pesawat masuk nyaris bersamaan, dan tombol **Main Lagi** serta **Unduh Hasil** (CSV, bisa dibuka di Excel).

**Murid**
1. Masuk: isi kode dan nama, pilih **Cowok / Cewek / Acak**, lalu sesuaikan karakter (rambut, kulit, hijab, kacamata,
   seragam, aksesori). Karakter tersimpan di HP.
2. **Lapangan Tunggu** (pangkalan antariksa): karakter semua teman berjalan-jalan dengan nama di atasnya, karakter
   sendiri berlabel **Kamu**. Ketuk karakter untuk melompat, kirim ikon sapaan. Ada **Cara Bermain** (4 langkah,
   bisa digeser), **Latihan Pemanasan** (5 soal, tanpa skor, tidak memengaruhi permainan), musik dengan tombol bisu.
3. Guru menekan **Bagi Kelompok**: pesawat timmu **mendarat**, nama pesawat muncul besar, kru **naik satu per satu**,
   lalu masuk **Ruang Tim** (potongan dalam pesawat dengan kursi kru).
4. Bermain: jawab soal pilihan ganda. Jawaban salah → **soal baru langsung muncul** (tanpa hitung mundur), hanya
   getar kecil dan bunyi lembut. Ada cincin kemajuan, rentetan benar beruntun (combo), dan peta mini yang mengikuti
   pesawat timmu (**Lihat Peta** membukanya layar penuh dan bisa di-zoom/digeser).
5. Sudah selesai duluan? Layar **menunggu teman** menampilkan kartu kursi teman yang belum selesai. Ketuk ikon
   (🔥 ❤ ⚡ ⭐ 👏 🚀 versi gambar sendiri) untuk **menyemangati**, tahan untuk hujan semangat. Teman yang sedang
   mengerjakan melihat ikon beterbangan dari tepi layar tanpa menutupi soal.
6. Akhir: statistik pribadi, penghargaan, peringkat, dan **kartu hasil PNG** yang bisa diunduh.

Jika halaman ter-refresh atau koneksi putus, murid otomatis masuk kembali dengan karakter, kelompok, dan progres yang sama.

---

## 5. Kalau laptop tidur atau internet putus

- **Laptop jangan ditutup dan jangan dibiarkan tidur** selama permainan. Peluncur mencoba mencegah tidur otomatis
  (Windows: `SetThreadExecutionState`, Mac: `caffeinate`). Jika tidak berhasil, tertulis peringatan di jendela hitam dan
  di halaman guru; atur sendiri lewat *Pengaturan > Daya* agar laptop tidak tidur.
- **Internet laptop putus sebentar**: game tetap ada di laptop. Saat internet pulih, murid tersambung ulang otomatis
  dengan progres yang sama.
- **Link internet berganti**: Cloudflare Quick Tunnel memberi link baru setiap kali tunnel dibuat ulang. Peluncur
  memantau link tiap 15 detik dan menyambung ulang sendiri. Bila link **berganti di tengah permainan**, peluncur
  membuka halaman guru lagi di link baru **dengan ruangan yang sama**, dan murid cukup membuka **link baru** lalu
  masuk dengan **nama yang sama** (progres mereka tetap). Bagikan link baru lewat WhatsApp/Zoom.
- **Laptop/aplikasi mati atau restart**: ruangan disimpan ke berkas `data/ruangan.json` setiap beberapa detik. Setelah
  peluncur dijalankan ulang, ruangan **pulih**: permainan yang sedang berjalan dipulihkan dalam keadaan **dijeda**
  (guru menekan **Lanjut**), dan murid masuk kembali dengan nama yang sama. Ruangan yang tidak aktif lebih dari 6 jam
  tidak dipulihkan.

---

## 6. Kalau link internet gagal dibuat

Peluncur menampilkan pesan dalam bahasa sederhana dan mencoba berurutan:
1. **Cloudflare Quick Tunnel** (3 kali percobaan).
2. **ngrok** (cadangan, kalau Anda punya akun gratis): salin `pengaturan.contoh.json` menjadi `pengaturan.json`, isi
   `"ngrokToken"` dengan token dari <https://dashboard.ngrok.com> dan pasang program ngrok.
3. **Mode WiFi sekolah**: murid hanya bisa ikut jika tersambung ke WiFi yang **sama** dengan laptop. Peluncur
   menampilkan alamat jaringan laptop (misalnya `http://192.168.1.12:3300/play`).

Penyebab umum: internet laptop putus, atau jaringan sekolah memblokir Cloudflare. Coba pakai **hotspot HP**.
Kalau firewall Windows bertanya saat pertama kali, pilih **Allow** untuk jaringan *Private*.

Untuk memaksa mode WiFi sekolah tanpa mencoba internet: isi `"mode": "lokal"` di `pengaturan.json`.

---

## 7. Keterbatasan Quick Tunnel (yang perlu diketahui)

- **Link berubah setiap sesi.** Link hari ini tidak berlaku besok. Bagikan link baru setiap kali menjalankan game.
- Gratis tanpa jaminan layanan: Cloudflare bisa mengganti atau menolak sewaktu-waktu. Cocok untuk kelas, bukan
  untuk ujian resmi.
- Kecepatan tergantung internet laptop (upload). Untuk 150 murid, koneksi rumah biasa sudah cukup
  (data per murid sangat kecil), tetapi jawaban bisa terasa tertunda 0,5–1 detik.
- Laptop harus **menyala dan online** selama permainan. Semua murid terhubung ke laptop itu.
- Link bisa dibuka siapa pun yang tahu alamatnya, tetapi **halaman guru terkunci**: hanya browser yang dibuka oleh
  peluncur yang bisa membuat dan mengendalikan ruangan. Murid hanya bisa membuka halaman siswa.

### Keamanan dasar
- Hanya folder `public` yang disajikan; berkas lain di komputer tidak bisa dibuka lewat link.
- Halaman guru memakai kunci rahasia yang dibuat baru setiap peluncur dijalankan.
- Batas koneksi per alamat IP dibuat longgar (400) supaya satu sekolah yang memakai satu IP tetap bisa masuk.
- Ukuran pesan dibatasi, nama murid dibersihkan (karakter HTML dibuang, maksimal 16 huruf), kiriman dibatasi
  kecepatannya (termasuk semangat: sekitar 8 ikon per detik per siswa), semua data masuk diperiksa ulang di server,
  dan sambungan lintas situs ditolak.
- Jawaban benar dan soal siswa lain **tidak pernah** dikirim ke browser siswa.

---

## 8. Pindah ke hosting permanen (nanti, kalau mau link tetap)

Tidak perlu dikerjakan sekarang. Singkatnya:
- Pilih layanan yang bisa menjalankan **Node.js** dan mendukung **WebSocket** (Render, Railway, Fly.io, atau VPS).
- *Build command*: `npm install --omit=dev`. *Start command*: `npm run lokal` (hanya server, tanpa tunnel). Variabel `PORT`
  diisi hosting otomatis. Variabel `RALLY_DATA` menentukan folder penyimpanan ruangan (bawaan `data/`; isi `mati` untuk mematikan).
- Aplikasi sudah memakai alamat relatif dan percaya proxy HTTPS, jadi bisa langsung di belakang proxy hosting.
- Halaman guru di hosting tanpa peluncur: isi variabel `RALLY_RAHASIA` dengan kata sandi acak, lalu buka
  `https://alamat-anda/masuk-guru?kunci=KATA_SANDI_ITU` sekali untuk masuk sebagai guru.
- Jangan jalankan lebih dari satu salinan untuk satu permainan.
- Pilih paket yang tidak "tidur" saat dipakai.

Menjalankan hanya server (tanpa tunnel, untuk uji atau hosting): `npm run lokal`
(halaman guru: `http://localhost:3300/host`, hanya bisa dibuka dari laptop itu sendiri).

---

## 9. Aturan penting game
- **Pesawat maju hanya bila SEMUA kru selesai** di planet itu.
- **Soal berbeda tiap siswa**, dibuat di server dengan benih acak per siswa; **jawaban dicek di server**.
- Pembagian bilangan bulat; pengurangan tidak negatif (kecuali guru mengaktifkan opsinya).
- **Jawaban salah**: soal diganti soal baru **langsung** (jeda setelah salah bisa diatur di Pengaturan lanjutan,
  bawaan 0 detik); jumlah benar yang sudah terkumpul tidak berkurang.
- **Semangat** hanya hiasan dan dukungan: tidak mengubah skor, kecepatan, atau soal. Hanya siswa yang sudah selesai di
  planet itu yang boleh mengirim, dan hanya ke teman satu kelompok yang belum selesai.
- **Murid terputus** lebih dari N detik (bawaan 90, bisa dimatikan) dianggap selesai di pos itu agar pesawat tidak tertahan.
  Pesawat yang seluruh krunya terputus tidak akan "menang sendiri".
- Guru bisa **melewati anggota** yang HP-nya mati (menu ⋯), dengan konfirmasi.
- Murid baru tidak bisa masuk setelah permainan dimulai; yang terputus bisa masuk lagi dengan nama yang sama.
- Nama kendaraan (52 nama bertema matematika dasar: Pi, Segitiga Emas, Kubus Super, …; tampil "Mobil Segitiga Emas" di Hutan
  dan "Pesawat Segitiga Emas" di Galaksi) tidak pernah kembar dalam satu ruangan, dan tidak memakai nama operasi hitung.
  Ada 12 desain × 15 warna × 6 pola di tiap dunia, jadi 30 kendaraan tetap bisa dibedakan lewat bentuk dan pola, bukan warna saja.

## 10. Pengujian otomatis

```bash
npm test            # soal + pembagian kelompok + bot server + uji server + uji dunia
npm run uji:soal    # pembuat soal
npm run uji:bagi    # pembagian kelompok: semua N (2-150) x K (2-batas), nama/desain pesawat unik, karakter
npm run uji:bot     # bot: 50, 52, 150 murid, murid lambat, terputus, dll. (aturan inti)
npm run uji:server  # kelompok dinamis, semangat, karakter, soal pengganti, data sampah, pemulihan server
npm run uji:dunia   # sistem dunia: ganti dunia di lobi, penguncian, logika identik di kedua dunia, pemulihan
npm run uji:antrean  # algoritma antrean kendaraan (1-30 kendaraan, tanpa saling menimpa)
npm run uji:lintasan # lintasan dan posisi kendaraan di kedua dunia: antrean, penyalipan, label, kamera, siswa, fps
npm run uji:peta    # peta kedua dunia: 2/6/15 pos x 3/10/30 kendaraan, 10 suasana, kecerahan, fps
npm run uji:dunia-layar # kesepuluh suasana di browser: kontras teks terukur, pakaian kru, tanpa sisa elemen, 30x ganti dunia
bash test/jalankan-semua.sh   # SEMUA uji untuk kedua dunia berurutan (sekitar 40 menit)
npm run uji:layar   # browser otomatis: alur siswa & guru, 5 ukuran layar, tangkapan layar, pemeriksaan tata letak
npm run uji:beban   # 150 siswa/30 pesawat, fps layar guru & siswa, sesi panjang dipercepat (memori)
npm run uji:audio   # audio: render offline + analisis sinyal
```
`uji:layar` dan `uji:beban` memakai Playwright (`npx playwright install chromium` bila diminta).
Pilih dunia untuk uji layar/bot/beban dengan `DUNIA=hutan` atau `DUNIA=galaksi` (dan `SUASANA=...`).
Hasil dan tangkapan layar ada di folder `test/` (`log-*.txt`, `screenshots-dunia/`).

## 11. Isi folder

| Berkas | Fungsi |
|---|---|
| `MULAI.bat` / `MULAI.command` | Peluncur satu klik (Windows / Mac) |
| `launcher.js` | Server + link internet + cegah tidur + buka halaman guru |
| `server.js` | Server (Express + Socket.IO), QR code, keamanan dasar, simpan/pulihkan ruangan |
| `lib/` | Soal, pembagian kelompok, nama/desain pesawat, aturan permainan |
| `public/shared/antrean.js` | Algoritma antrean kendaraan di pos (murni, deterministik) |
| `public/shared/lintasan.js` | Lintasan: formasi antrean, penyalipan, mode menunggu hidup, label/lencana, kamera kelompok depan, mini-peta |
| `public/demo-lintasan.html` | Halaman peragaan cepat banyak kelompok di satu pos |
| `public/host.*` | Halaman guru |
| `public/play.*`, `public/tunggu.js`, `public/pembuat.js` | Halaman siswa, ruang tunggu, pembuat karakter |
| `public/shared/dunia.js` | **Sistem dunia**: data tiap dunia (kata sebutan, suasana, kendaraan, pakaian kru, musik) dan pemasangannya |
| `public/shared/galaksi.js` | Satu mesin peta (Canvas 2D berlapis) untuk kedua dunia |
| `public/shared/galaksi-aset.js`, `hutan-aset.js`, `hutan-peta.js` | Bahan gambar Galaksi, bahan gambar Hutan (pohon, landmark, gerbang), dan kulit peta Hutan |
| `public/shared/kru*.js`, `pesawat.js`, `mobil.js`, `ikon.js`, `pangkalan.js` | Karakter kru, pesawat, mobil, ikon semangat, lapangan tunggu (Basecamp/Pangkalan) |
| `public/shared/hutan.css`, `antariksa.css` | Gaya terang Dunia Hutan dan gaya dasar Galaksi |
| `DESAIN_DUNIA.md` | Cara menambah dunia baru |
| `public/shared/audio.js` | Musik dan efek suara orisinal (Web Audio) |
| `LAPORAN_PERBAIKAN.md` | Hasil audit bug dan perbaikannya |
| `pengaturan.contoh.json` | Contoh pengaturan (port, mode, token ngrok) |
| `test/` | Skrip uji dan hasilnya |
