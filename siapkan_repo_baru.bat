@echo off
title KasetAwan - Generator Catalog Repositori Baru

echo ========================================================
echo   KASETAWAN - GENERATOR CATALOG.JSON REPOSITORI BARU
echo ========================================================
echo.

if not exist "lagu" (
    mkdir "lagu"
    echo Folder 'lagu' belum ada, sudah dibuatkan.
    echo Silakan taruh file audio (.mp3 / .opus / .m4a / .ogg / .wav)
    echo ke dalam folder 'lagu' terlebih dahulu, lalu jalankan ulang file ini.
    pause
    exit /b
)

echo Memindai file audio di dalam folder 'lagu'...
powershell -NoProfile -Command "$songs = Get-ChildItem -Path 'lagu' -File | Where-Object { $_.Extension -match '\.(mp3|opus|m4a|ogg|wav)$' } | ForEach-Object { @{ id=$_.BaseName; title=$_.BaseName; artist='Koleksi GitHub'; audio_url='lagu/' + $_.Name; size_mb=[math]::Round($_.Length/1MB, 2) } }; @{ songs=$songs } | ConvertTo-Json -Depth 3 | Set-Content -Encoding UTF8 'catalog.json'"

echo.
echo ========================================================
echo   BERHASIL! File catalog.json sudah dibuat di folder ini.
echo   Sekarang buka GitHub Desktop -> Commit to main -> Push origin.
echo ========================================================
pause