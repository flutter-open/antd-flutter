#!/usr/bin/env bash
set -euo pipefail

# 本地打包脚本（macOS）：Web + macOS release，产物输出到 dist/
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "[信息] 拉取依赖"
flutter pub get

rm -rf dist
mkdir -p dist

echo "[信息] 构建 Web release"
flutter build web --release --pwa-strategy=none
cp -R build/web dist/web

if [[ "$(uname -s)" == "Darwin" ]]; then
  echo "[信息] 构建 macOS release"
  flutter build macos --release
  cp -R "build/macos/Build/Products/Release/AntdFlutterApp.app" dist/
fi

echo "[完成] 产物已输出到 $ROOT/dist"
