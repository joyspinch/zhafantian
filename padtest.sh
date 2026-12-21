#!/usr/bin/env bash
# 手柄 + Steam 全流程自测（需要图形界面、屏幕解锁、窗口可见）。用法：./padtest.sh [截图目录]
#   用 Zan.Gamepad 的 VirtualGamepad 只按按钮走完：暂停→设置改音量→开局→选牌/出牌/换牌→结算→集市购买→下一关→暂停放弃。
#   同时用 Zan.Sdk.Steam 的假 steam_api 库验证：成就映射写入 Steam、Overlay 打开时自动暂停。
set -euo pipefail
cd "$(dirname "$0")"
ZAN_HOME="${ZAN_HOME:-$(cd "$(dirname "$0")" && while [ "$PWD" != "/" ] && [ ! -d "$PWD/zan-lang" ]; do cd ..; done; [ -d "$PWD/zan-lang" ] && echo "$PWD/zan-lang" || echo "$HOME/Desktop/zan-lang")}"
ZAN_PACKAGES_DIR="${ZAN_PACKAGES_DIR:-$(dirname "$ZAN_HOME")/zan-packages-split}"
./build.sh >/dev/null
clang -shared -fPIC -fvisibility=hidden -o build/libfake_steam.dylib "$ZAN_PACKAGES_DIR/zan-sdk-steam/tests/fixtures/fake_steam_api.c"
F="$PWD/build/libfake_steam.dylib"
SHOTS="${1:-}"
[ -n "$SHOTS" ] && mkdir -p "$SHOTS"
ZFT_MUTE=1 ZFT_PADTEST=1 ZFT_SHOTS="$SHOTS" ZFT_STEAMTEST="$F" ZAN_STEAM_LIB="$F" ./build/zhafantian 2>&1 | grep -E "^\[(padtest|boot)\]" | grep -v "waiting:"
