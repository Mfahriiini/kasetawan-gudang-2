@echo off
title KasetAwan - Generator Catalog Mode Gabung (C:\xampp\htdocs\kasetawan\kasetawan-gudang-2)

set "TARGET_DIR=C:\xampp\htdocs\kasetawan\kasetawan-gudang-2"

echo ========================================================
echo   KASETAWAN - GENERATOR CATALOG.JSON (MODE GABUNG)
echo   Target: %TARGET_DIR%
echo ========================================================
echo.

if not exist "%TARGET_DIR%" (
    echo [ERROR] Folder target tidak ditemukan: %TARGET_DIR%
    pause
    exit /b
)

cd /d "%TARGET_DIR%"

if not exist "lagu" (
    mkdir "lagu"
    echo Folder 'lagu' sudah dibuatkan. Masukkan file audio lalu jalankan ulang.
    pause
    exit /b
)

echo Memindai lagu baru dan menggabungkan dengan catalog.json lama...
powershell -NoProfile -Command ^
"$existing = @(); ^
if (Test-Path 'catalog.json') { ^
    try { ^
        $raw = Get-Content 'catalog.json' -Raw -Encoding UTF8 | ConvertFrom-Json; ^
        if ($raw.songs) { $existing = @($raw.songs) } ^
    } catch {} ^
}; ^
$scanned = @(Get-ChildItem -Path 'lagu' -File | Where-Object { $_.Extension -match '\.(mp3|opus|m4a|ogg|wav)$' } | ForEach-Object { ^
    [PSCustomObject]@{ ^
        id = $_.BaseName; ^
        title = $_.BaseName; ^
        artist = 'Gudang 2 GitHub'; ^
        audio_url = 'lagu/' + $_.Name; ^
        size_mb = [math]::Round($_.Length/1MB, 2) ^
    } ^
}); ^
$map = [ordered]@{}; ^
foreach ($s in $existing) { if ($s.id) { $map[$s.id] = $s } }; ^
foreach ($s in $scanned) { if ($s.id) { $map[$s.id] = $s } }; ^
$merged = @($map.Values); ^
@{ songs = $merged } | ConvertTo-Json -Depth 3 | Set-Content -Encoding UTF8 'catalog.json'; ^
Write-Host ('Total lagu di catalog.json sekarang: ' + $merged.Count)"

echo.
echo ========================================================
echo   BERHASIL! Daftar lagu lama tetap aman dan digabung.
echo   Sekarang buka GitHub Desktop -> Commit to main -> Push origin.
echo ========================================================
pause