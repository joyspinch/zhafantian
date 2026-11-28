#!/usr/bin/env bash
# 平衡仿真：机器人自动打 N 局，统计死在第几底。
set -euo pipefail
cd "$(dirname "$0")"
ZAN_HOME="${ZAN_HOME:-$HOME/Desktop/zan-lang}"
mkdir -p build
"$ZAN_HOME/build/zanc" tests/sim.zan src/game "${COMMON:-../common}/platform/src" --auto-stdlib --package-project "$ZAN_HOME" -o build/sim 2>&1 | grep -v -E "debug info with an invalid version|duplicate libraries|nounwind|^Optimization report|^  (Escape|ARC|DCE|Devirt):" || true
./build/sim
