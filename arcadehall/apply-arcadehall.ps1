# ArcadeHall customization for an installed RetroBat (Windows)
# - Chinese UI, start on the FinalBurn Neo arcade list, FBNeo as default core
# - Chinese names for KOF97 and other classic arcade games
# - Creates roms\fbneo and a readme
# It never downloads or ships any ROM / BIOS.
param([string]$RetroBatDir = "")

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

function Test-RetroBat($d) { return ($d -and (Test-Path (Join-Path $d "emulationstation"))) }

if (-not (Test-RetroBat $RetroBatDir)) {
    foreach ($c in @((Split-Path -Parent $here), "C:\RetroBat", "D:\RetroBat", "E:\RetroBat")) {
        if (Test-RetroBat $c) { $RetroBatDir = $c; break }
    }
}
if (-not (Test-RetroBat $RetroBatDir)) {
    Write-Host "Cannot find RetroBat. Enter the RetroBat folder (e.g. C:\RetroBat):" -ForegroundColor Yellow
    $RetroBatDir = Read-Host
    if (-not (Test-RetroBat $RetroBatDir)) { Write-Host "Not a RetroBat folder: $RetroBatDir" -ForegroundColor Red; exit 1 }
}
Write-Host "RetroBat: $RetroBatDir" -ForegroundColor Cyan

$es = Get-Process -Name "emulationstation" -ErrorAction SilentlyContinue
if ($es) { Write-Host "Please close RetroBat / EmulationStation first, then run again." -ForegroundColor Red; exit 1 }

$stamp = Get-Date -Format "yyyyMMdd-HHmmss"

# 1) es_settings.cfg
$settingsPath = Join-Path $RetroBatDir "emulationstation\.emulationstation\es_settings.cfg"
New-Item -ItemType Directory -Force -Path (Split-Path $settingsPath) | Out-Null
if (Test-Path $settingsPath) {
    Copy-Item $settingsPath "$settingsPath.bak-$stamp"
    [xml]$xml = Get-Content -Raw -Encoding UTF8 $settingsPath
} else {
    [xml]$xml = '<?xml version="1.0"?><config></config>'
}
$root = $xml.DocumentElement
$want = [ordered]@{
    "Language"        = "zh_CN"
    "StartupSystem"   = "fbneo"
    "fbneo.emulator"  = "libretro"
    "fbneo.core"      = "fbneo"
    "neogeo.emulator" = "libretro"
    "neogeo.core"     = "fbneo"
}
foreach ($k in $want.Keys) {
    $node = $root.SelectSingleNode("string[@name='$k']")
    if (-not $node) {
        $node = $xml.CreateElement("string")
        $node.SetAttribute("name", $k)
        [void]$root.AppendChild($node)
    }
    $node.SetAttribute("value", $want[$k])
}
$xml.Save($settingsPath)
Write-Host "[OK] es_settings.cfg (Chinese UI, start on FinalBurn Neo, FBNeo core)" -ForegroundColor Green

# 2) Chinese game names in arcaderoms.xml
$arcadePath = Join-Path $RetroBatDir "emulationstation\resources\arcaderoms.xml"
$names = Import-Csv -Encoding UTF8 (Join-Path $here "zh_names.csv")
if (Test-Path $arcadePath) {
    Copy-Item $arcadePath "$arcadePath.bak-$stamp"
    [xml]$ax = Get-Content -Raw -Encoding UTF8 $arcadePath
    $n = 0
    foreach ($g in $names) {
        $rom = $ax.DocumentElement.SelectSingleNode("rom[@id='$($g.rom)']")
        if (-not $rom) { $rom = $ax.CreateElement("rom"); $rom.SetAttribute("id", $g.rom); [void]$ax.DocumentElement.AppendChild($rom) }
        $rom.SetAttribute("name", $g.name); $n++
    }
    $ax.Save($arcadePath)
    Write-Host "[OK] Chinese names for $n games" -ForegroundColor Green
} else {
    Write-Host "[skip] arcaderoms.xml not found" -ForegroundColor Yellow
}

# 3) ROM folder + readme
$romDir = Join-Path $RetroBatDir "roms\fbneo"
New-Item -ItemType Directory -Force -Path $romDir | Out-Null
$guide = Join-Path $here "README-zh.md"
if (Test-Path $guide) { Copy-Item $guide (Join-Path $RetroBatDir "街机厅使用指南.md") -Force }
Set-Content -Encoding UTF8 -Path (Join-Path $romDir "_把ROM放这里.txt") -Value @"
把你自己合法拥有的街机 ROM 压缩包放在这个文件夹，不要解压：
  kof97.zip   拳皇97
  neogeo.zip  Neo Geo BIOS（所有 Neo Geo 游戏都需要，如拳皇、合金弹头）
放好后重启 RetroBat，或在主菜单里选"更新游戏列表"。
"@
Write-Host "[OK] ROM folder: $romDir" -ForegroundColor Green
Write-Host ""
Write-Host "Done. Put kof97.zip + neogeo.zip into roms\fbneo, then start RetroBat." -ForegroundColor Cyan
