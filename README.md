# 炸翻天

斗地主牌型 × 肉鸽构筑。用斗地主牌型出牌计分，压过桌上地主的牌就「管上」盖印、倍率翻倍；8 底 × 3 关，每关一位地主，Boss 地主各带一条规矩。

设计文档、数值框架、仿真结果、上架清单见 [DESIGN.md](DESIGN.md)。

**内容**：76 件法宝 · 20 条 Boss 规矩 · 9 套起始牌组 · 加倍 0–10 难度阶梯 · 无尽模式 · 每日挑战 · 35 个成就（解锁新法宝与牌组）· 法宝图鉴

全部美术与音效均为程序化生成（牌面、法宝、印章、Karplus-Strong 古筝配乐），**零外部素材，无授权风险**。

## 玩法要点

- 牌型：单张、对子、三张、三带一/二、顺子、连对、飞机、四带二、炸弹、王炸，各有等级（秘籍升级）
- 得分 = 筹 × 倍；牌型底分 + 每张牌点数 + 改造牌（金边/朱砂/翡翠/福字）+ 法宝
- **管上**：按斗地主规则压过地主当前的牌 → ×2（铜锣 ×3）；炸弹管一切
- 集市：76 种法宝（48 件开局可用，其余靠成就解锁）、10 种符、11 本秘籍；可刷新、可出售
- 牌组构筑：复刻符复制牌（可刻意凑炸弹）、焚符精简牌组
- 种子可复现：同种子同牌序同集市

操作：左键选牌 · 右键取消 · Enter 出牌 · D 换牌 · M 静音 · Esc 返回菜单

## 构建

需要 `zan-lang`（默认 `~/Desktop/zan-lang`，可用 `ZAN_HOME` 覆盖）。

```bash
./build.sh                 # 开发版 → build/zhafantian
./package-mac.sh           # 旧的简易打包（仅 arm64）→ dist/；正式发行用 ../tools/release/package-mac.sh（universal、Info.plist、dmg、--smoke）
./test.sh                  # 逻辑单元测试（数据表、牌型、每件法宝 × 每条规矩、存档往返）+ 存档文件层（旧档迁移、损坏回退）
./padtest.sh [截图目录]    # 虚拟手柄 + 假 Steam 库全流程自测（需要窗口可见）
./sim.sh                   # 平衡仿真：牌组 × 加倍矩阵 + 健全性断言（ZFT_SIM_RUNS=每格局数，默认 60）
```

构建会引用 `../common/platform/src`、`../common/steam/src`、`../common/input/src`（只读）。Windows 需在 Windows 上用 `build.sh`（Git Bash）或 `tools/release/package-win.ps1` 构建。

> macOS 首次构建如报 `_zan_gui_composite_surface` 未定义，是 zan-lang 仓库里预置的 macOS 驱动过旧，先在 zan-lang 下运行 `scripts/build_macos_gui.sh macos-arm64`。

## 自测

| 环境变量 | 作用 |
|---|---|
| `ZFT_TOUR=<目录>` | 自动巡演各界面并截图（截图上下颠倒，用 `sips -f vertical` 翻正） |
| `ZFT_AUTOPLAY=<局数>` | 机器人经由游戏流程连打多局，12 倍速，冒烟测全流程 |
| `ZFT_MUTE=1` | 静音 |
| `ZFT_PROFILE=<目录>` | 用指定目录的存档（巡演/自动驾驶默认不读写真实存档） |

## 结构

```
src/game/   纯逻辑（无界面）：牌与牌型、计分、地主出牌、局内/局间状态、机器人
            Relics 法宝表 · Defs 符/Boss/牌组/加倍 · Flow 局内流程与集市 · Meta 成就/解锁/存档数据
src/view/   画面：G 绘图门面、Art 程序化美术、Fx 特效、Sound 合成音频、Game 状态机与各界面
src/main.zan 入口 + 巡演/自动驾驶/图标渲染
tests/sim.zan 平衡仿真    tests/unit.zan 单元测试
```

存档：`~/Library/Application Support/Zhafantian/saves/profile.sav`（Windows `%APPDATA%\ZanGames\Zhafantian\saves`，Linux `~/.local/share/Zhafantian/saves`），原子写 + 校验 + `.bak`；旧版 `~/.zhafantian/profile.txt` 首次启动自动迁移（旧档改名 `.migrated` 保留）。设置在同目录 `settings.json`。Esc / 手柄 Start 打开暂停与设置。

## 上架前待办

- 换成自己的 `BUNDLE_ID`，用开发者证书签名并公证（目前是临时签名）
- 图标圆角外为黑底，需换透明底版本
- Windows/Steam 构建与 Steamworks（成就、云存档）
- 设置菜单（音量/全屏）、新手引导、英文本地化、手柄——详见 DESIGN.md §8
