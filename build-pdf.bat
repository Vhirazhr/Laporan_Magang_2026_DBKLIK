@echo off
setlocal
cd /d "%~dp0"

echo ==============================================
echo  BUILD LAPORAN MAGANG 2026 - DB KLIK
echo  XeLaTeX + Biber (tanpa Make dan tanpa Perl)
echo ==============================================
echo.

where xelatex >nul 2>&1
if errorlevel 1 (
  echo [ERROR] xelatex tidak ditemukan.
  echo Pastikan MiKTeX terpasang dan folder bin MiKTeX ada di PATH.
  echo Coba jalankan: xelatex --version
  exit /b 1
)

where biber >nul 2>&1
if errorlevel 1 (
  echo [ERROR] biber tidak ditemukan.
  echo Buka MiKTeX Console ^> Packages, cari dan install paket biber.
  echo Setelah itu tutup dan buka kembali CMD.
  exit /b 1
)

if not exist output mkdir output

echo [1/4] Menjalankan XeLaTeX...
xelatex -interaction=nonstopmode -file-line-error -output-directory=output main.tex
if errorlevel 1 goto :failed

echo.
echo [2/4] Memproses daftar pustaka dengan Biber...
biber --input-directory=output --output-directory=output main
if errorlevel 1 goto :failed

echo.
echo [3/4] Memperbarui referensi dan daftar isi...
xelatex -interaction=nonstopmode -file-line-error -output-directory=output main.tex
if errorlevel 1 goto :failed
xelatex -interaction=nonstopmode -file-line-error -output-directory=output main.tex
if errorlevel 1 goto :failed

echo.
echo [4/4] Menyalin PDF hasil akhir...
if not exist output\main.pdf goto :failed
copy /Y output\main.pdf output\Laporan_Magang_2026_DBKLIK.pdf >nul

echo.
echo ==============================================
echo  BERHASIL!
echo  File: output\Laporan_Magang_2026_DBKLIK.pdf
echo ==============================================
exit /b 0

:failed
echo.
echo [GAGAL] Proses kompilasi berhenti.
echo Periksa pesan error di atas atau file output\main.log.
exit /b 1
