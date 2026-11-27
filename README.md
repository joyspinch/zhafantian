# 炸翻天

斗地主牌型 × 肉鸽构筑。用斗地主牌型出牌计分，压过桌上地主的牌就「管上」盖印、倍率翻倍；8 底 × 3 关，每关一位地主，Boss 地主各带一条规矩。

全部美术与音效均为程序化生成（牌面、法宝、印章、Karplus-Strong 古筝配乐），**零外部素材，无授权风险**。

## 玩法要点

- 牌型：单张、对子、三张、三带一/二、顺子、连对、飞机、四带二、炸弹、王炸，各有等级（秘籍升级）
- 得分 = 筹 × 倍；牌型底分 + 每张牌点数 + 改造牌（金边/朱砂/翡翠/福字）+ 法宝
- **管上**：按斗地主规则压过地主当前的牌 → ×2（铜锣 ×3）；炸弹管一切
- 集市：22 种法宝、6 种符、11 本秘籍；可刷新、可出售
- 牌组构筑：复刻符复制牌（可刻意凑炸弹）、焚符精简牌组
- 种子可复现：同种子同牌序同集市

操作：左键选牌 · 右键取消 · Enter 出牌 · D 换牌 · M 静音 · Esc 返回菜单

## 构建

需要 `zan-lang`（默认 `~/Desktop/zan-lang`，可用 `ZAN_HOME` 覆盖）。

```bash
./build.sh                 # 开发版 → build/zhafantian
./package-mac.sh           # 发布版 → dist/炸翻天.app + dist/炸翻天-mac.zip
./sim.sh                   # 数值平衡仿真（机器人打 60 局，统计死在第几底）
```

Windows：`zanc src --auto-stdlib --package-project <zan-lang> --publish -o zhafantian.exe`。

> macOS 首次构建如报 `_zan_gui_composite_surface` 未定义，是 zan-lang 仓库里预置的 macOS 驱动过旧，先在 zan-lang 下运行 `scripts/build_macos_gui.sh macos-arm64`。

## 自测

| 环境变量 | 作用 |
|---|---|
| `ZFT_TOUR=<目录>` | 自动巡演各界面并截图（截图上下颠倒，用 `sips -f vertical` 翻正） |
| `ZFT_AUTOPLAY=<局数>` | 机器人经由游戏流程连打多局，12 倍速，冒烟测全流程 |
| `ZFT_MUTE=1` | 静音 |

## 结构

```
src/game/   纯逻辑（无界面）：牌与牌型、计分、地主出牌、局内/局间状态、机器人
src/view/   画面：G 绘图门面、Art 程序化美术、Fx 特效、Sound 合成音频、Game 状态机与各界面
src/main.zan 入口 + 巡演/自动驾驶/图标渲染
tests/sim.zan 平衡仿真
```

存档：`~/.zhafantian/profile.txt`（Windows 为 `%APPDATA%\zhafantian`）。

## 上架前待办

- 换成自己的 `BUNDLE_ID`，用开发者证书签名并公证（目前是临时签名）
- 图标圆角外为黑底，需换透明底版本
- Windows/Steam 构建与 Steamworks（成就、云存档）
- 更多内容：法宝数量、无尽模式、每日种子挑战、本地化
