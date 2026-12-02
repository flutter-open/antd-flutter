$ErrorActionPreference = "Stop"

# 本地打包脚本（Windows）：Web + Windows release，产物输出到 dist\
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

Write-Host "[信息] 拉取依赖"
flutter pub get

if (Test-Path "dist") { Remove-Item -Recurse -Force "dist" }
New-Item -ItemType Directory -Path "dist" | Out-Null

Write-Host "[信息] 构建 Web release"
flutter build web --release --pwa-strategy=none
Copy-Item -Recurse "build\web" "dist\web"

if ($IsWindows -or $env:OS -eq "Windows_NT") {
    Write-Host "[信息] 构建 Windows release"
    flutter build windows --release
    Copy-Item -Recurse "build\windows\x64\runner\Release\*" "dist\"
}

Write-Host "[完成] 产物已输出到 $Root\dist"
