#!/usr/bin/env bash
# 逻辑单元测试（不含界面）。用法：./test.sh
set -euo pipefail
cd "$(dirname "$0")"
ZAN_HOME="${ZAN_HOME:-$HOME/Desktop/zan-lang}"
mkdir -p build
"$ZAN_HOME/build/zanc" tests/unit.zan src/game --auto-stdlib --package-project "$ZAN_HOME" -o build/unit 2>&1 | grep -v -E "debug info with an invalid version|duplicate libraries|nounwind|^Optimization report|^  (Escape|ARC|DCE|Devirt):|^Compiled" || true
./build/unit
