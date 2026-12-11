# Sistem DUNIA (paket tema): cara kerja dan cara menambah dunia baru

**Prinsip:** logika permainan (server: soal, kelompok, progres, skor, semangat) TIDAK tahu soal tampilan. Server hanya menyimpan dua nilai di
pengaturan ruangan, `dunia` dan `tema` (suasana), memvalidasinya (`lib/ruangan.js`: `DUNIA_SAH`, `SUASANA`) dan mengirimnya ke semua layar.
Semua yang terlihat dan terdengar ditentukan di browser oleh satu paket per dunia.

## Isi satu paket dunia
| Bagian | Berkas | Keterangan |
|---|---|---|
| Data dan kata sebutan | `public/shared/dunia.js` (`DEF`) | nama, kalimat, lima suasana, kata ("mobil"/"pesawat", "pos"/"planet", "basecamp"/"pangkalan", tulisan START) |
| Kendaraan | `mobil.js`, `pesawat.js` | API sama: `svg(bentuk, pola, warna, opsi)`, `sprite(...)` (12 desain x 6 pola) |
| Pakaian kru | `kru.js` (`Kru.dunia`) | 'petualang' atau 'antariksa'; ikut berganti otomatis lewat `Dunia.pasang` |
| Kulit peta | `hutan-aset.js` + `hutan-peta.js` (Hutan), bagian galaksi di `galaksi.js` + `galaksi-aset.js` | mesin `galaksi.js` memanggil `_hGambar` bila dunia terang |
| Gaya antarmuka | `hutan.css` (variabel dan penimpa `html[data-dunia="hutan"]`), `antariksa.css` | |
| Adegan ruang tunggu | `pangkalan.js` (`latarHutan`, `latarGalaksi`) | |
| Musik dan efek | `audio.js` (mode musik dan `A.dunia` untuk efek) | Hutan memakai lagu pop-elektronik bergaya rally |
| Komentator, pembukaan, kartu hasil | `host.js` (`KALIMAT`), `play.js` (`buatKartu`) | memakai `Dunia.k(kunci)` |

## Menambah dunia baru (misalnya "Dunia Laut")
1. Server: tambahkan id ke `DUNIA_SAH` dan lima suasana ke `SUASANA` di `lib/ruangan.js` (tidak ada logika lain yang berubah).
2. `dunia.js`: tambah satu entri di `DEF` (nama, suasana, kata sebutan) dan tambahkan id ke `URUT`.
3. Buat modul kendaraan dengan API `svg/sprite` yang sama dan daftarkan di `D.modul`.
4. Tambahkan pakaian kru di `kru.js` dan kulit peta (kelas `HutanAset` sebagai contoh).
5. Tambahkan gaya `html[data-dunia="..."]` dan adegan ruang tunggu di `pangkalan.js`.
6. Jalankan `npm run uji:dunia`, `uji:peta`, `uji:dunia-layar` (data uji mengikuti daftar dunia).

## Aturan pergantian dunia
- Guru boleh mengganti dunia/suasana di lobi: server memvalidasi, lalu SEMUA layar siswa menerima status baru dan memanggil
  `Dunia.pasang`, yang mengganti atribut `data-dunia`/`data-suasana`, pakaian kru, dan memberi tahu pendengar (lapangan, Ruang Tim, logo).
- Setelah misi dimulai dunia dikunci (server menolak); suasana dalam dunia yang sama masih boleh diganti lewat menu "Ganti suasana".
- Layar masuk siswa menanyakan `/api/dunia/KODE` begitu kode ruangan lengkap, supaya sudah bergaya dunia pilihan guru sebelum siswa masuk.
