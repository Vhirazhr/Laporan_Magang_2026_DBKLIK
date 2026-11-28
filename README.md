# Laporan Magang 2026 — DB Klik

Aplikasi laporan magang berbasis React + TypeScript untuk dokumentasi pekerjaan System Analyst pada pengembangan fitur Chart of Account (COA).

## Menjalankan secara lokal

```bash
npm install
npm run dev
```

## Build

```bash
npm run build
```

## Export laporan

- **Word (.docx):** tombol `Export Word` menyusun dokumen Word yang dapat diedit.
- **PDF (.pdf):** tombol `Export PDF` membuat PDF ukuran A4 langsung dari aplikasi.

Lengkapi identitas, periode magang, nama pembimbing, dan bukti kegiatan sebelum laporan dikumpulkan. Naskah awal di aplikasi disusun dari uraian tugas yang sudah diberikan dan bagian yang belum diketahui sengaja diberi penanda untuk dilengkapi.

## GitHub Pages

Workflow GitHub Actions tersedia pada `.github/workflows/deploy.yml`. Aktifkan **Settings → Pages → Build and deployment → Source: GitHub Actions**. Setelah workflow berhasil, aplikasi dapat dibuka di:

`https://vhirazhr.github.io/Laporan_Magang_2026_DBKLIK/`

Untuk embed ke situs lain:

```html
<iframe
  src="https://vhirazhr.github.io/Laporan_Magang_2026_DBKLIK/"
  width="100%"
  height="900"
  style="border:0;"
  loading="lazy"
  title="Laporan Magang DB Klik 2026"
></iframe>
```
