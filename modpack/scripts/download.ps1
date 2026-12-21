# ============================================================
# download.ps1 — загрузчик модпака «Живой аниме-мир»
# Minecraft 1.20.1 + Forge 47.x (TLauncher, одиночная игра)
# Запуск:  powershell -ExecutionPolicy Bypass -File download.ps1
# Опции:   -MinecraftDir "D:\Games\.minecraft"  -IncludeOptional  -DryRun
# Скрипт сам находит свежайшие совместимые файлы (Forge 1.20.1)
# на CurseForge/Modrinth/GitHub и складывает их в mods/
# ============================================================
param(
    [string]$MinecraftDir = (Join-Path $env:APPDATA '.minecraft'),
    [string]$Manifest     = (Join-Path $PSScriptRoot 'mods.json'),
    [switch]$IncludeOptional,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
$ProgressPreference    = 'SilentlyContinue'   # Invoke-WebRequest быстрее
$UA = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) LivingAnimeWorld-Installer/1.0'

function Say($msg, $color = 'Gray') { Write-Host $msg -ForegroundColor $color }

# ---------- источники ----------
function Resolve-Modrinth($m) {
    $loaders = '["forge"]'; $vers = '["1.20.1"]'
    $url = "https://api.modrinth.com/v2/project/$($m.slug)/version?loaders=$loaders&game_versions=$vers"
    $versions = Invoke-RestMethod -Uri $url -Headers @{ 'User-Agent' = $UA }
    if (-not $versions -or $versions.Count -eq 0) { return $null }
    # приоритет: release -> beta -> alpha; внутри — порядок API (новые сверху)
    $v = $versions | Where-Object { $_.version_type -eq 'release' } | Select-Object -First 1
    if (-not $v) { $v = $versions | Where-Object { $_.version_type -eq 'beta' } | Select-Object -First 1 }
    if (-not $v) { $v = $versions | Select-Object -First 1 }
    $f = $v.files | Select-Object -First 1
    [pscustomobject]@{ Version = $v.version_number; File = $f.filename; Url = $f.url; Page = "https://modrinth.com/mod/$($m.slug)" }
}

function Resolve-CurseForge($m) {
    # 1) находим проект по slug
    $search = Invoke-RestMethod -Uri "https://www.curseforge.com/api/v1/mods/search?gameId=432&slug=$($m.slug)&index=0&pageSize=5" -Headers @{ 'User-Agent' = $UA; 'Accept' = 'application/json' }
    $proj = $search.data | Where-Object { $_.slug -eq $m.slug } | Select-Object -First 1
    if (-not $proj) { return $null }
    # 2) листаем файлы, фильтруем: 1.20.1 + Forge + релиз
    for ($page = 0; $page -lt 4; $page++) {
        $files = Invoke-RestMethod -Uri "https://www.curseforge.com/api/v1/mods/$($proj.id)/files?index=$($page*50)&pageSize=50" -Headers @{ 'User-Agent' = $UA; 'Accept' = 'application/json' }
        $cand = $files.data | Where-Object {
            $_.gameVersions -contains '1.20.1' -and
            $_.releaseType -eq 1 -and
            $_.fileName -notmatch 'fabric|quilt|neoforge' -and
            (($_.gameVersions -contains 'Forge') -or ($_.fileName -match 'forge|universal')) -and
            (-not $m.pattern -or $_.displayName -match $m.pattern -or $_.fileName -match $m.pattern)
        } | Select-Object -First 1
        if ($cand) {
            return [pscustomobject]@{
                Version = $cand.displayName
                File    = $cand.fileName
                Url     = "https://www.curseforge.com/minecraft/mc-mods/$($m.slug)/download/$($cand.id)"
                Page    = "https://www.curseforge.com/minecraft/mc-mods/$($m.slug)/files"
            }
        }
        if ($files.pagination.totalCount -le (($page+1)*50)) { break }
    }
    # запасной вариант: бета
    $files = Invoke-RestMethod -Uri "https://www.curseforge.com/api/v1/mods/$($proj.id)/files?index=0&pageSize=50" -Headers @{ 'User-Agent' = $UA; 'Accept' = 'application/json' }
    $cand = $files.data | Where-Object {
        $_.gameVersions -contains '1.20.1' -and $_.fileName -notmatch 'fabric|quilt|neoforge' -and
        (-not $m.pattern -or $_.displayName -match $m.pattern -or $_.fileName -match $m.pattern)
    } | Select-Object -First 1
    if ($cand) {
        return [pscustomobject]@{ Version = $cand.displayName; File = $cand.fileName; Url = "https://www.curseforge.com/minecraft/mc-mods/$($m.slug)/download/$($cand.id)"; Page = "https://www.curseforge.com/minecraft/mc-mods/$($m.slug)/files" }
    }
    return $null
}

function Resolve-GitHub($m) {
    $rel = Invoke-RestMethod -Uri "https://api.github.com/repos/$($m.owner)/$($m.repo)/releases/latest" -Headers @{ 'User-Agent' = $UA }
    $asset = $rel.assets | Where-Object { $_.name -like $m.asset } | Select-Object -First 1
    if (-not $asset) { return $null }
    [pscustomobject]@{ Version = $rel.tag_name; File = $asset.name; Url = $asset.browser_download_url; Page = "https://github.com/$($m.owner)/$($m.repo)/releases" }
}

# ---------- загрузка ----------
function Get-File($info, $destDir) {
    $dest = Join-Path $destDir $info.File
    if (Test-Path $dest) { Say "  уже скачан: $($info.File)" 'DarkGray'; return $true }
    if ($DryRun) { Say "  [dry-run] скачал бы: $($info.File)" 'Yellow'; return $true }
    Say "  качаю: $($info.File) ..." 'Cyan'
    try {
        Invoke-WebRequest -Uri $info.Url -OutFile $dest -UserAgent $UA -MaximumRedirection 10
        Say "  OK ($([math]::Round((Get-Item $dest).Length/1MB,2)) МБ)" 'Green'
        return $true
    } catch {
        Say "  ОШИБКА загрузки: $($_.Exception.Message)" 'Red'
        if (Test-Path $dest) { Remove-Item $dest -Force }
        Say "  Скачай вручную: $($info.Url)" 'Yellow'
        return $false
    }
}

# ---------- основной проход ----------
if (-not (Test-Path $Manifest)) { throw "Не найден манифест: $Manifest" }
$cfg = Get-Content $Manifest -Raw -Encoding UTF8 | ConvertFrom-Json

$modsDir      = Join-Path $MinecraftDir 'mods'
$resDir       = Join-Path $MinecraftDir 'resourcepacks'
$shaderDir    = Join-Path $MinecraftDir 'shaderpacks'
foreach ($d in @($modsDir, $resDir, $shaderDir)) { if (-not (Test-Path $d)) { New-Item -ItemType Directory -Path $d | Out-Null } }

Say "=== Загрузка модпака «Живой аниме-мир» (MC $($cfg.target.minecraft), Forge) ===" 'White'
Say "Папка игры: $MinecraftDir"
if ($DryRun) { Say "Режим dry-run — файлы не качаются" 'Yellow' }
Say ""

$report = @()
$fail = @()
foreach ($m in $cfg.mods) {
    if ($m.skip) { Say "— $($m.name): пропущен (см. инструкцию)" 'DarkGray'; continue }
    if ($m.optional -and -not $IncludeOptional) { Say "— $($m.name): опциональный, пропуск (включить: -IncludeOptional)" 'DarkGray'; continue }
    if ($m.source -eq 'manual') { Say "— $($m.name): ручная установка — $($m.note)" 'Yellow'; continue }

    Say "$($m.name):" 'White'
    $info = $null
    try {
        switch ($m.source) {
            'modrinth'   { $info = Resolve-Modrinth $m }
            'curseforge' { $info = Resolve-CurseForge $m }
            'github'     { $info = Resolve-GitHub $m }
        }
    } catch { Say "  ошибка запроса: $($_.Exception.Message)" 'Red' }

    if (-not $info) {
        Say "  НЕ НАЙДЕН под Forge 1.20.1! Страница: https://www.curseforge.com/minecraft/mc-mods/$($m.slug)" 'Red'
        $fail += $m.name
        $report += [pscustomobject]@{ Mod = $m.name; Version = 'НЕ НАЙДЕН'; File = ''; Status = 'FAIL' }
        continue
    }
    $destDir = switch ($m.target) { 'resourcepacks' { $resDir } 'shaderpacks' { $shaderDir } default { $modsDir } }
    $ok = Get-File $info $destDir
    $report += [pscustomobject]@{ Mod = $m.name; Version = $info.Version; File = $info.File; Status = $(if ($ok) { 'OK' } else { 'ERR' }) }
}

# ---------- итоги ----------
Say ""
Say "=== Итог ===" 'White'
$report | Format-Table -AutoSize | Out-String | Write-Host
$report | Export-Csv -Path (Join-Path $PSScriptRoot 'download-report.csv') -NoTypeInformation -Encoding UTF8
if ($fail.Count -gt 0) {
    Say "Не найдены (скачать вручную): $($fail -join ', ')" 'Red'
} else {
    Say "Все моды загружены!" 'Green'
}
Say "Отчёт: scripts/download-report.csv. Дальше — инструкция INSTALL.md" 'White'
