# Laporan Magang Industri 2026 — DB Klik

Repository ini merupakan proyek penulisan laporan Magang Industri berbasis **LaTeX** untuk mendokumentasikan pekerjaan sebagai Intern System Analyst pada pengembangan fitur Chart of Accounts (COA).

## Prinsip proyek

- LaTeX adalah sumber utama naskah.
- Setiap bab dan bagian awal dipisahkan ke file `.tex`.
- PDF dihasilkan dengan XeLaTeX + Biber.
- DOCX dapat dibuat menggunakan Pandoc sebagai format pertukaran/edit lanjutan; hasil konversi perlu diperiksa ulang tata letaknya.
- GitHub menyimpan histori perubahan seluruh naskah.

## Struktur

```text
.
├── main.tex
├── preamble.tex
├── references.bib
├── frontmatter/
│   ├── cover.tex
│   ├── lembar-pengesahan-lapangan.tex
│   ├── lembar-pengesahan-kampus.tex
│   ├── abstrak.tex
│   ├── kata-pengantar.tex
│   └── daftar-lampiran.tex
├── chapters/
│   ├── bab1.tex
│   ├── bab2.tex
│   ├── bab3.tex
│   ├── bab4.tex
│   ├── bab5.tex
│   └── bab6.tex
├── appendices/
│   └── lampiran.tex
├── figures/
├── scripts/
└── output/
```

## Ketentuan format

Template laporan Magang Industri Politeknik Negeri Malang digunakan sebagai acuan struktur. Pengaturan LaTeX yang sudah diterapkan:

- Kertas A4.
- Times New Roman 12 pt jika font tersedia; pada runner Linux digunakan TeX Gyre Termes sebagai substitusi metrically compatible.
- Margin kiri 4 cm; atas, kanan, dan bawah 3 cm.
- Spasi 1,5 dan indentasi awal paragraf 1 cm.
- Bagian awal memakai angka Romawi kecil.
- Bagian utama memakai angka Arab.
- Sitasi dan daftar pustaka menggunakan biblatex gaya APA.

## Build lokal

Persyaratan:
- TeX Live (XeLaTeX, latexmk, Biber, paket LaTeX yang dipakai).
- Pandoc (hanya untuk DOCX).
- GNU Make (opsional, untuk perintah singkat).

### PDF

```bash
latexmk -xelatex -usebiber -interaction=nonstopmode -file-line-error -outdir=output main.tex
cp output/main.pdf output/Laporan_Magang_2026_DBKLIK.pdf
```

Atau:

```bash
make pdf
```

### Word (DOCX)

```bash
make word
```

Konversi DOCX melalui Pandoc adalah konversi dari sumber LaTeX, bukan jaminan tata letak identik dengan PDF. Periksa kembali tabel, diagram, nomor halaman, dan halaman pengesahan setelah konversi.

### Bersihkan file hasil compile

```bash
make clean
```


## Build di Windows (CMD) tanpa Make dan Perl

Jika perintah `make` tidak dikenali atau `latexmk` meminta Perl, gunakan skrip berikut dari folder utama repository:

```cmd
build-pdf.bat
```

Skrip ini menjalankan XeLaTeX, Biber, lalu XeLaTeX dua kali untuk memperbarui referensi dan daftar isi. Skrip tidak memerlukan GNU Make maupun Perl. Tetap diperlukan MiKTeX/TeX Live yang menyediakan `xelatex` dan `biber`.

Periksa ketersediaan program:

```cmd
xelatex --version
biber --version
```

Jika `biber` belum dikenali, buka MiKTeX Console → Packages, cari paket `biber`, lalu install. Tutup dan buka kembali CMD setelah perubahan instalasi/PATH.

PDF hasil build berada di:

```text
output\\Laporan_Magang_2026_DBKLIK.pdf
```

Untuk menggunakan `latexmk` di Windows, install Perl (misalnya Strawberry Perl) dan pastikan folder `perl.exe` masuk ke PATH. Cara ini opsional karena `build-pdf.bat` tidak menggunakan latexmk.

## GitHub Actions

Workflow `.github/workflows/compile.yml` menjalankan kompilasi PDF dan konversi DOCX ketika ada push ke branch `main`, lalu mengunggah keduanya sebagai artifact workflow.

Untuk mengunduh hasil:
1. Buka tab **Actions**.
2. Pilih workflow **Compile LaTeX report**.
3. Buka run terbaru yang berhasil.
4. Unduh artifact `Laporan-Magang-2026-DBKLIK`.

## Bagian yang harus dilengkapi

Naskah awal menggunakan placeholder karena informasi berikut belum diberikan:
- Nama lengkap, NIM, program studi, dan periode magang.
- Nama, alamat, profil, visi-misi, struktur organisasi, dan aspek manajemen perusahaan.
- Nama sistem tempat fitur COA dikembangkan.
- Logbook bertanggal dan rincian aktivitas harian.
- Rincian kebutuhan dan perilaku aktual fitur COA.
- Detail PRD, jumlah test case, hasil pass/fail, temuan dan tindak lanjut.
- Status persetujuan user dan deployment akhir.
- Nama pembimbing, koordinator program studi, dosen pembimbing, dan ketua jurusan.

Jangan mengisi informasi yang belum diverifikasi dengan asumsi. Lampirkan hanya dokumentasi yang diizinkan perusahaan; samarkan data pelanggan, transaksi, kredensial, dan informasi internal yang bersifat rahasia.

## Catatan

BAB V pada template merupakan tugas khusus (opsional). Dalam proyek ini BAB V dipakai untuk membahas pekerjaan khusus fitur COA. Sesuaikan penomoran apabila arahan pembimbing berbeda.
