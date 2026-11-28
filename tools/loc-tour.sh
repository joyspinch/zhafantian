#!/usr/bin/env bash
# 每种语言跑一遍 ZFT_TOUR 巡演截图，并输出运行期缺键报告（必须为空）与截断次数。
# 用法：tools/loc-tour.sh [语言...]     默认：10 种语言 + qps 伪本地化
#   截图：build/loc-tour/<语言>/*.png    报告：build/loc-tour/<语言>/missing.json
# 需要图形界面、屏幕解锁、窗口可见。
set -uo pipefail
cd "$(dirname "$0")/.."
COMMON="${COMMON:-../common}"
LANGS=("$@"); [ ${#LANGS[@]} -eq 0 ] && LANGS=(qps zh-Hans zh-Hant en ja ko ru de fr es pt-BR)
./build.sh >/dev/null
mkdir -p build/loc-tour/qps-pack
python3 -I "$COMMON/platform/tools/loc.py" pseudo lang --out build/loc-tour/qps-pack/qps.json >/dev/null
fail=0
for L in "${LANGS[@]}"; do
  D="build/loc-tour/$L"; rm -rf "$D"; mkdir -p "$D"
  EXTRA=(); [ "$L" = qps ] && EXTRA=(ZAN_LANG_DIR="$PWD/build/loc-tour/qps-pack")
  out=$(env ${EXTRA[@]+"${EXTRA[@]}"} ZFT_MUTE=1 ZAN_LANG="$L" ZFT_TOUR="$PWD/$D" ZFT_LOC_REPORT="$PWD/$D/missing.json" timeout 240 ./build/zhafantian 2>&1 | grep "^\[loc\]")
  n=$(ls "$D"/*.png 2>/dev/null | wc -l | tr -d ' ')
  miss=$(python3 -c "import json,sys;d=json.load(open('$D/missing.json'));print(sum(len(v) for v in d.values()))" 2>/dev/null || echo "?")
  echo "$L: shots=$n missing=$miss  $out"
  [ "$miss" = "0" ] || fail=1
done
exit $fail
