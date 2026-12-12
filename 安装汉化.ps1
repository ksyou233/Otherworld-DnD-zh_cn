# Otherworld [Dungeons & Dragons] 全量汉化补丁 - 安装脚本
# 用法：右键“使用 PowerShell 运行”，或在 PowerShell 中执行：
#   powershell -ExecutionPolicy Bypass -File .\安装汉化.ps1
$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "=== Otherworld 全量汉化补丁 安装程序 ===" -ForegroundColor Cyan

# 1) 定位整合包实例目录
$candidates = @()
$candidates += (Split-Path -Parent $here)
$candidates += (Get-Location).Path
$candidates += $PSScriptRoot
$instance = $null
foreach ($c in $candidates) {
  if ($c -and (Test-Path (Join-Path $c "options.txt")) -and (Test-Path (Join-Path $c "mods"))) { $instance = (Resolve-Path $c).Path; break }
}
if (-not $instance) {
  $input = Read-Host "未自动找到整合包目录。请粘贴实例根目录（含 mods 与 options.txt 的文件夹）"
  if (Test-Path (Join-Path $input "options.txt")) { $instance = (Resolve-Path $input).Path } else { Write-Host "路径无效，已退出。" -ForegroundColor Red; exit 1 }
}
Write-Host "实例目录：$instance"

# 2) 备份
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backup = Join-Path $instance "_汉化补丁备份_$stamp"
New-Item -ItemType Directory -Path $backup -Force | Out-Null
Copy-Item (Join-Path $instance "options.txt") (Join-Path $backup "options.txt") -Force
if (Test-Path (Join-Path $instance "config\ftbquests\quests")) {
  New-Item -ItemType Directory -Path (Join-Path $backup "config\ftbquests") -Force | Out-Null
  Copy-Item (Join-Path $instance "config\ftbquests\quests") (Join-Path $backup "config\ftbquests\quests") -Recurse -Force
}
Write-Host "已备份原文件到：$backup"

# 3) 安装资源包
$rp = Join-Path $instance "resourcepacks"
if (-not (Test-Path $rp)) { New-Item -ItemType Directory -Path $rp -Force | Out-Null }
$packSrc = Join-Path $here "resourcepacks\Otherworld-汉化补丁"
$packDst = Join-Path $rp "Otherworld-汉化补丁"
if (Test-Path $packSrc) {
  if (Test-Path $packDst) { Remove-Item $packDst -Recurse -Force }
  Copy-Item $packSrc $packDst -Recurse -Force
  Write-Host "资源包已复制：$packDst" -ForegroundColor Green
} elseif (Test-Path (Join-Path $here "resourcepacks\Otherworld-汉化补丁.zip")) {
  Copy-Item (Join-Path $here "resourcepacks\Otherworld-汉化补丁.zip") $rp -Force
  Write-Host "资源包 zip 已复制" -ForegroundColor Green
}

# 4) 安装 FTB 任务书汉化（覆盖 config）
$qsrc = Join-Path $here "config-patch\config\ftbquests\quests"
if (-not (Test-Path $qsrc)) { $qsrc = Join-Path $here "config\ftbquests\quests" }
$qdst = Join-Path $instance "config\ftbquests\quests"
if (Test-Path $qsrc) {
  New-Item -ItemType Directory -Path $qdst -Force | Out-Null
  Copy-Item (Join-Path $qsrc "*") $qdst -Recurse -Force
  Write-Host "FTB 任务书汉化已覆盖（备份见上方目录）" -ForegroundColor Green
}
$fsrc = Join-Path $here "config\fancymenu"
if (Test-Path $fsrc) {
  $fdst = Join-Path $instance "config\fancymenu"
  Copy-Item (Join-Path $fsrc "*") $fdst -Recurse -Force
  Write-Host "FancyMenu 菜单文案已覆盖" -ForegroundColor Green
}

# 5) 修改 options.txt：设置语言、启用资源包
$optPath = Join-Path $instance "options.txt"
$lines = Get-Content $optPath -Encoding UTF8
$newLines = @()
$packId = "file/Otherworld-汉化补丁"
$seenPacks = $false
foreach ($line in $lines) {
  if ($line -match '^lang:') { $newLines += 'lang:zh_cn'; continue }
  if ($line -match '^resourcePacks:') {
    $seenPacks = $true
    $json = $line.Substring("resourcePacks:".Length)
    try { $arr = @($json | ConvertFrom-Json) } catch { $arr = @("vanilla") }
    if ($arr -notcontains $packId) { $arr = @($arr) + $packId }
    $newLines += ('resourcePacks:' + (ConvertTo-Json $arr -Compress))
    continue
  }
  $newLines += $line
}
if (-not $seenPacks) { $newLines += ('resourcePacks:["vanilla","' + $packId + '"]') }
Set-Content -Path $optPath -Value $newLines -Encoding UTF8
Write-Host "已设置游戏语言为简体中文，并启用汉化资源包" -ForegroundColor Green

Write-Host ""
Write-Host "安装完成！直接启动游戏即可。若资源包未生效，请在 选项-资源包 中确认 'Otherworld-汉化补丁' 位于最右侧（最高优先级）。" -ForegroundColor Cyan
Write-Host "卸载方法：把 $backup 中的文件复制回实例目录，并删除 resourcepacks\Otherworld-汉化补丁。"
Read-Host "按回车退出"
