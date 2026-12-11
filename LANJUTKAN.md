# Untuk yang melanjutkan proyek ini

Game kuis matematika balapan kelompok, dua dunia: **Rally Hutan Ceria** dan **Misi Galaksi**.
Penjelasan lengkap ada di [README.md](README.md); halaman ini hanya ringkasannya.

## Mulai dari nol

1. Pasang Node.js versi 18 atau lebih baru dari https://nodejs.org
2. Unduh proyek ini (tombol **Code → Download ZIP** di GitHub, atau `git clone`).
3. Di dalam folder proyek jalankan `npm install`.
4. Nyalakan: klik dua kali `MULAI.bat` (Windows) atau `MULAI.command` (Mac), atau `npm start`.

## Menguji

- `npm test` : aturan game, soal, pembagian kelompok, dan dua dunia (tanpa peramban).
- Uji tampilan butuh Chromium: jalankan `npx playwright install chromium` sekali, lalu
  `npm run uji:lintasan`, `npm run uji:layar`, `node test/uji-podium.js`, `node test/uji-link.js`.

## Aturan inti yang tidak boleh berubah

- Kendaraan maju hanya bila **semua** anggota kelompok selesai.
- Soal berbeda untuk tiap siswa, jawaban diperiksa di server.
- Kelompok sama rata (selisih paling banyak 1 orang).
- Semua gambar dan suara buatan sendiri.

## Yang belum selesai

- Podium dengan nama semua anggota: uji penuh dunia Misi Galaksi (`DUNIA=galaksi node test/uji-podium.js`)
  belum diselesaikan, dan laporan akhirnya belum ditulis.
- `npm run uji:layar` belum dijalankan ulang setelah satu pemilih (selector) di berkas ujinya diganti.
- Link internet masih memakai Cloudflare Quick Tunnel, jadi alamatnya berganti setiap dinyalakan ulang.
  Rencana link tetap (misalnya Tailscale Funnel) belum dipasang.
