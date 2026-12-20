#!/usr/bin/env bash
# 单元测试（不含界面）。用法：./test.sh
#   build/unit：逻辑（数据表、牌型、法宝、规矩、存档往返）
#   build/save：存档文件层（旧档迁移、损坏回退、备份恢复），用到 common/platform
set -euo pipefail
cd "$(dirname "$0")"
ZAN_HOME="${ZAN_HOME:-$(cd "$(dirname "$0")" && while [ "$PWD" != "/" ] && [ ! -d "$PWD/zan-lang" ]; do cd ..; done; [ -d "$PWD/zan-lang" ] && echo "$PWD/zan-lang" || echo "$HOME/Desktop/zan-lang")}"
ZAN_PACKAGES_DIR="${ZAN_PACKAGES_DIR:-$(dirname "$ZAN_HOME")/zan-packages-split}"
ZAN_PKG_ARGS=()
[ -d "$ZAN_PACKAGES_DIR" ] && ZAN_PKG_ARGS=(--pkg-dir "$ZAN_PACKAGES_DIR")
COMMON="${COMMON:-../common}"
FILTER="debug info with an invalid version|duplicate libraries|nounwind|^Optimization report|^  (Escape|ARC|DCE|Devirt):|^Compiled"
mkdir -p build
"$ZAN_HOME/build/zanc" tests/unit.zan src/game "$COMMON/platform/src" --auto-stdlib --package-project "$ZAN_HOME" "${ZAN_PKG_ARGS[@]}" -o build/unit 2>&1 | grep -v -E "$FILTER" || true
./build/unit
"$ZAN_HOME/build/zanc" tests/save.zan src/game src/view/Profile.zan "$COMMON/platform/src" --auto-stdlib --package-project "$ZAN_HOME" "${ZAN_PKG_ARGS[@]}" -o build/save 2>&1 | grep -v -E "$FILTER" || true
# 有真实旧档就拷一份进去比对（只读，不动原文件）
LEGACY="$HOME/.zhafantian/profile.txt"
[ -f "$LEGACY" ] || LEGACY="$LEGACY.migrated"   # 已迁移过的旧档也能拿来比对
if [ -f "$LEGACY" ]; then ./build/save "$LEGACY"; else ./build/save; fi
# 语言包：缺键 / 多余键 / 占位符 / 空译文 / 残留汉字（超长只警告）
python3 -I "$COMMON/platform/tools/loc.py" check lang --langs all --quiet
