# Demo 资产与注册表生成（Windows 实现）
$ErrorActionPreference = "Stop"
Set-Location (Split-Path -Parent $PSScriptRoot)
& dart run tool/gen_demos.dart @args
exit $LASTEXITCODE
