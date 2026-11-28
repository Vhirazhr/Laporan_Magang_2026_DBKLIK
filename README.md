# Laporan Magang Industri 2026 — DB Klik

Repository ini merupakan proyek penulisan laporan Magang Industri berbasis **LaTeX** untuk mendokumentasikan pekerjaan sebagai Intern System Analyst pada analisis kebutuhan dan pengujian integrasi fitur Chart of Accounts (COA).

## Prinsip proyek

- LaTeX adalah sumber utama naskah.
- Setiap bab dan bagian awal dipisahkan ke file .tex.
- PDF dihasilkan dengan XeLaTeX + Biber.
- DOCX dapat dibuat menggunakan Pandoc sebagai format pertukaran/edit lanjutan; hasil konversi perlu diperiksa ulang tata letaknya.
- GitHub menyimpan histori perubahan seluruh naskah.

## Struktur

    .
    ├── main.tex
    ├── preamble.tex
    ├── references.bib
    ├── frontmatter/
    ├── chapters/
    │   ├── bab1.tex
    │   ├── bab2.tex
    │   ├── bab3.tex
    │   ├── bab4.tex
    │   ├── bab5.tex
    │   └── bab6.tex
    ├── appendices/
    ├── figures/
    ├── scripts/
    ├── build-pdf.bat
    └── output/

## Susunan laporan

Susunan mengikuti Template Laporan Magang Industri Politeknik Negeri Malang:
- BAB I Pendahuluan: profil perusahaan dan lingkup unit kerja.
- BAB II Kajian Teoritis: System Analyst, rekayasa kebutuhan, PRD, COA, GL, dan pengujian.
- BAB III Aktivitas Penugasan: realisasi kegiatan, relevansi teori-praktik, flowchart, dokumen, otorisasi, serta strength dan weakness.
- BAB IV Rekomendasi: usulan perbaikan proses yang dapat diterapkan.
- BAB V Tugas Khusus: analisis pemeriksaan integrasi COA pada staging.
- BAB VI Kesimpulan dan Saran.
- Lampiran: bukti kegiatan, requirement, flowchart, PRD, test case, hasil testing, dan persetujuan.

## Bukti pemeriksaan COA yang digunakan

Dokumen pendukung internal **Laporan Pengecekan Integrasi COA—Staging** (5 November 2026, 66 halaman) digunakan sebagai sumber pembahasan tugas khusus. Dokumen tersebut memuat 31 butir pemeriksaan pada enam area: wadah COA, integrasi transaksi per fitur, ketepatan akun, asal-usul transaksi, kesamaan COA dengan GL, dan pemeriksaan GL sebagai sumber COA.

Ringkasan yang dicatat dokumen: 8 butir sesuai, 13 tidak sesuai, 7 perlu diperiksa, 1 belum dapat dibuktikan, dan 2 belum dikembangkan. Pemeriksaan dilakukan pada lingkungan staging dan bersifat baca-saja. Angka ini merupakan snapshot tanggal pemeriksaan, bukan klaim kondisi sistem saat ini atau kondisi production.

## Ketentuan format

Template laporan magang digunakan sebagai acuan struktur. Pengaturan LaTeX:
- Kertas A4.
- Times New Roman 12 pt jika font tersedia; pada runner Linux digunakan TeX Gyre Termes sebagai substitusi.
- Margin kiri 4 cm; atas, kanan, dan bawah 3 cm.
- Spasi 1,5 dan indentasi awal paragraf 1 cm.
- Bagian awal memakai angka Romawi kecil.
- Bagian utama memakai angka Arab.
- Sitasi dan daftar pustaka menggunakan biblatex gaya APA.

## Build lokal

Persyaratan:
- MiKTeX atau TeX Live yang menyediakan XeLaTeX dan Biber.
- Pandoc hanya untuk DOCX.
- GNU Make opsional.

### Windows CMD: PDF tanpa Make dan Perl

Jalankan dari folder utama repository:

    build-pdf.bat

Skrip menjalankan XeLaTeX, Biber, lalu XeLaTeX dua kali. Tidak memerlukan GNU Make atau Perl.

Periksa program yang dibutuhkan:

    xelatex --version
    biber --version

PDF berada di output/Laporan_Magang_2026_DBKLIK.pdf.

### PDF menggunakan Make

    make pdf

### Word (DOCX)

    make word

Konversi DOCX melalui Pandoc tidak menjamin tata letak identik dengan PDF. Periksa kembali tabel, diagram, penomoran, dan halaman pengesahan.

### Bersihkan file hasil compile

    make clean

## GitHub Actions

Workflow .github/workflows/compile.yml menjalankan kompilasi PDF dan konversi DOCX ketika ada push ke branch main.

Untuk mengunduh hasil:
1. Buka tab **Actions**.
2. Pilih workflow **Compile LaTeX report**.
3. Buka run terbaru yang berhasil.
4. Unduh artifact **Laporan-Magang-2026-DBKLIK**.

## Bagian yang harus dilengkapi

Naskah telah diperluas dengan materi dan data yang tersedia, tetapi masih memerlukan data yang hanya dapat dikonfirmasi oleh mahasiswa atau perusahaan:
- Nama lengkap, NIM, program studi, dan periode magang.
- Nama badan usaha resmi, alamat, profil, visi-misi, struktur organisasi, strategi bisnis, dan aspek manajemen perusahaan.
- Nama divisi, pembimbing lapangan, serta jadwal kerja aktual.
- Tanggal kegiatan harian dari logbook.
- PRD, flowchart final, timeline, daftar task, dan test case aktual.
- Nama alat automation testing, cakupan skrip, log eksekusi, dan hasil aktual.
- Status persetujuan user dan status penerapan akhir.
- Nama pembimbing akademik, koordinator program studi, dan ketua jurusan.

Jangan mengisi informasi yang belum diverifikasi dengan asumsi. Lampirkan hanya dokumentasi yang diizinkan perusahaan; samarkan data pelanggan, transaksi, kredensial, alamat internal, dan informasi rahasia.

## Catatan penting tentang hasil pemeriksaan staging

Dokumen pemeriksaan staging adalah bukti pemeriksaan baca-saja pada tanggal yang disebutkan. Dokumen tersebut tidak membuktikan bahwa semua temuan telah diperbaiki, bahwa automation testing tertentu telah berhasil, atau bahwa kondisi production sama dengan staging. Tambahkan bukti pengujian dan status penyelesaian terbaru sebelum laporan diserahkan.
