#!/usr/bin/env bash
# 编译《炸翻天》。用法：./build.sh [额外 zanc 参数...]   输出：build/zhafantian（可用 OUT= 覆盖）
# 共享层（只读引用）：common/platform/src（存档/设置/显示/本地化）、common/steam/src、common/input/src（手柄）。
# 不引 common/kit：本作有自己的 G/Art 绘制层，kit 的 Snap/Rng 会与本作同名类冲突。
set -euo pipefail
cd "$(dirname "$0")"
ZAN_HOME="${ZAN_HOME:-$HOME/Desktop/zan-lang}"
OUT="${OUT:-build/zhafantian}"
mkdir -p "$(dirname "$OUT")"
COMMON="${COMMON:-../common}"
"$ZAN_HOME/build/zanc" src "$COMMON/platform/src" "$COMMON/steam/src" "$COMMON/input/src" --auto-stdlib --package-project "$ZAN_HOME" "$@" -o "$OUT" 2>&1 \
  | grep -v -E "debug info with an invalid version|duplicate libraries|nounwind|^Optimization report|^  (Escape|ARC|DCE|Devirt):" || true
test -x "$OUT"
