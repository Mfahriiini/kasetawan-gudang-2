@echo off
title KasetAwan - Penyedot Lagu YouTube Otomatis

echo ========================================================
echo   KASETAWAN - PENYEDOT LAGU YOUTUBE KE FOLDER LAGU
echo ========================================================
echo.

where yt-dlp >nul 2>nul
if %errorlevel% neq 0 (
    echo [1/3] Menginstal mesin yt-dlp otomatis...
    winget install -e --id yt-dlp.yt-dlp --accept-source-agreements --accept-package-agreements >nul 2>nul
    pip install -U yt-dlp >nul 2>nul
)

where ffmpeg >nul 2>nul
if %errorlevel% neq 0 (
    echo [1/3] Menginstal mesin audio ffmpeg...
    winget install -e --id Gyan.FFmpeg --accept-source-agreements --accept-package-agreements >nul 2>nul
)

if not exist "lagu" mkdir "lagu"

echo.
set "LINK="
set /p LINK="1. Tempel Link YouTube (Lagu / Playlist / Mix) lalu Enter: "
if "%LINK%"=="" (
    echo Link tidak boleh kosong!
    pause
    exit /b
)

set "JUMLAH=15"
set /p JUMLAH="2. Ketik ANGKA jumlah lagu (contoh: 15, lalu Enter): "

echo.
echo [2/3] Sedang menyedot maksimal %JUMLAH% lagu ke folder 'lagu'...
yt-dlp -x --audio-format mp3 --audio-quality 128K --max-downloads %JUMLAH% --match-filter "duration > 60 & duration < 600" --ignore-errors --no-overwrites -o "lagu/%%(title)s.%%(ext)s" "%LINK%"

echo.
echo [3/3] Memperbarui daftar isi catalog.json otomatis...
powershell -NoProfile -Command "$songs = Get-ChildItem -Path 'lagu' -File | Where-Object { $_.Extension -match '\.(mp3|opus|m4a|ogg|wav)$' } | ForEach-Object { @{ id=$_.BaseName; title=$_.BaseName; artist='Koleksi YouTube'; audio_url='lagu/' + $_.Name; size_mb=[math]::Round($_.Length/1MB, 2) } }; @{ songs=$songs } | ConvertTo-Json -Depth 3 | Set-Content -Encoding UTF8 'catalog.json'"

echo.
echo ========================================================
echo   SELESAI! Silakan buka GitHub Desktop lalu Commit & Push!
echo ========================================================
pause