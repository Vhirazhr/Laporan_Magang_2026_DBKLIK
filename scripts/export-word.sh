#!/usr/bin/env bash
set -euo pipefail

mkdir -p output

if ! command -v pandoc >/dev/null 2>&1; then
  echo "Pandoc belum terpasang. Install Pandoc lalu jalankan make word."
  exit 1
fi

# Pandoc membaca berkas sumber LaTeX secara berurutan.
# Hasil DOCX adalah konversi yang perlu diperiksa kembali tata letaknya.
pandoc \
  --from=latex \
  --to=docx \
  --standalone \
  --citeproc \
  --bibliography=references.bib \
  --metadata title="Laporan Magang Industri - DB Klik" \
  frontmatter/cover.tex \
  frontmatter/lembar-pengesahan-lapangan.tex \
  frontmatter/lembar-pengesahan-kampus.tex \
  frontmatter/abstrak.tex \
  frontmatter/kata-pengantar.tex \
  chapters/bab1.tex \
  chapters/bab2.tex \
  chapters/bab3.tex \
  chapters/bab4.tex \
  chapters/bab5.tex \
  chapters/bab6.tex \
  appendices/lampiran.tex \
  --output=output/Laporan_Magang_2026_DBKLIK.docx

echo "DOCX berhasil dibuat: output/Laporan_Magang_2026_DBKLIK.docx"
