# 炸翻天 · 术语表 / Glossary

> **AI 翻译，上架前需母语校对。** All non-Chinese text in `lang/*.json` was machine-translated by an AI and must be proofread by native speakers before release.

- 源语言：`zh-Hans.json`（完整底本）。其余 9 种：zh-Hant、en、ja、ko、ru、de、fr、es、pt-BR。
- 占位符 `{0}{1}…` 必须原样保留；`¥` 是游戏内货币（铜钱）符号，所有语言保留 `¥`。
- 数字缩写：`num.style` = `cjk`（万/亿；zh-Hant 用 萬/億，ja 用 万/億，ko 用 만/억）或 `west`（M / B）。
- 键名规则：`模块.含义`；数据表是动态键 `relic.<id>.name/desc`、`boss.<id>.name/desc`、`deck.<id>.*`、`item.<id>.*`、`ach.<id>.*`、`combo.<type>.name`、`enh.<n>.*`、`stake.<lv>.desc`，由 `tools/lang-sync.py` 从代码生成进底本。

## 核心术语

| 中文 | zh-Hant | en | ja | ko | ru | de | fr | es | pt-BR |
|---|---|---|---|---|---|---|---|---|---|
| 地主（对手） | 地主 | Landlord | 地主 | 지주 | Помещик | Gutsherr | Seigneur | Terrateniente | Senhorio |
| 小地主 / 大地主 / Boss 地主 | 小地主 / 大地主 / Boss 地主 | Small / Big / Boss Landlord | 小地主 / 大地主 / ボス地主 | 소지주 / 대지주 / 보스 지주 | Малый / Большой помещик / Босс | Kleiner / Großer / Boss-Gutsherr | Petit / Grand / Seigneur boss | Pequeño / Gran / Jefe | Pequeno / Grande / Chefe |
| 管上（压过地主的牌） | 管上 | Beat | 制圧 | 제압 | Перебить | Stechen | Surpasser | Superar | Superar |
| 出牌 / 换牌 | 出牌 / 換牌 | Play / Discard | 出す / 交換 | 내기 / 교체 | Сыграть / Сброс | Ausspielen / Abwerfen | Jouer / Défausser | Jugar / Descartar | Jogar / Descartar |
| 筹 × 倍 | 籌 × 倍 | Chips × Mult | チップ × 倍率 | 칩 × 배율 | Фишки × Множ. | Chips × Mult | Jetons × Mult | Fichas × Mult | Fichas × Mult |
| 铜钱 | 銅錢 | coins | 銭 | 동전 | монеты | Münzen | pièces | monedas | moedas |
| 底（8 底一局） | 底 | Ante | アンティ | 단계 | Анте | Ante | Mise | Apuesta | Rodada |
| 关 | 關 | round | ラウンド | 라운드 | раунд | Runde | manche | ronda | fase |
| 法宝 | 法寶 | Relic | 秘宝 | 보물 | Реликвия | Relikt | Relique | Reliquia | Relíquia |
| 符 | 符 | Talisman | 札 | 부적 | Талисман | Talisman | Talisman | Talismán | Talismã |
| 秘籍 | 秘笈 | Manual | 秘伝書 | 비급 | Трактат | Lehrbuch | Manuel | Manual | Manual |
| 集市 | 集市 | Market | 市場 | 시장 | Рынок | Markt | Marché | Mercado | Mercado |
| 加倍（难度） | 加倍 | Stake | 加倍 | 배판 | Ставка | Einsatz | Mise | Apuesta | Aposta |
| 改造（牌） | 改造 | Enhancement | 強化 | 강화 | Улучшение | Veredelung | Amélioration | Mejora | Melhoria |
| 金边 / 朱砂 / 翡翠 / 福字 | 金邊 / 硃砂 / 翡翠 / 福字 | Gilded / Cinnabar / Jade / Fortune | 金縁 / 朱砂 / 翡翠 / 福 | 금테 / 주사 / 비취 / 복 | Позолота / Киноварь / Нефрит / Удача | Vergoldet / Zinnober / Jade / Glück | Doré / Cinabre / Jade / Fortune | Dorada / Cinabrio / Jade / Fortuna | Dourada / Cinábrio / Jade / Fortuna |
| 无尽 | 無盡 | Endless | エンドレス | 무한 | Бесконечный | Endlos | Infini | Infinito | Infinito |
| 每日挑战 | 每日挑戰 | Daily Challenge | デイリー | 일일 도전 | Ежедневное | Tagesaufgabe | Défi du jour | Reto diario | Desafio diário |
| 种子 | 種子 | Seed | シード | 시드 | Сид | Seed | Graine | Semilla | Semente |

## 牌型（斗地主）

| 中文 | zh-Hant | en | ja | ko | ru | de | fr | es | pt-BR |
|---|---|---|---|---|---|---|---|---|---|
| 单张 | 單張 | Single | シングル | 싱글 | Одиночка | Einzel | Simple | Simple | Simples |
| 对子 | 對子 | Pair | ペア | 페어 | Пара | Paar | Paire | Pareja | Par |
| 三张 | 三張 | Trio | スリー | 트리플 | Тройка | Drilling | Brelan | Trío | Trinca |
| 三带一 | 三帶一 | Trio + 1 | スリー+1 | 트리플+1 | Тройка+1 | Drilling+1 | Brelan+1 | Trío+1 | Trinca+1 |
| 三带二 | 三帶二 | Trio + Pair | スリー+ペア | 트리플+페어 | Тройка+пара | Drilling+Paar | Brelan+paire | Trío+pareja | Trinca+par |
| 顺子 | 順子 | Straight | ストレート | 스트레이트 | Стрит | Straße | Suite | Escalera | Sequência |
| 连对 | 連對 | Pair Straight | 連ペア | 연속 페어 | Стрит пар | Paarstraße | Suite de paires | Escalera de parejas | Sequência de pares |
| 飞机 | 飛機 | Airplane | 飛行機 | 비행기 | Самолёт | Flugzeug | Avion | Avión | Avião |
| 四带二 | 四帶二 | Four + Two | フォー+2 | 포카드+2 | Каре+2 | Vierling+2 | Carré+2 | Póker+2 | Quadra+2 |
| 炸弹 | 炸彈 | Bomb | 爆弾 | 폭탄 | Бомба | Bombe | Bombe | Bomba | Bomba |
| 王炸 | 王炸 | Rocket | ロケット | 로켓 | Ракета | Rakete | Fusée | Cohete | Foguete |
| 大王 / 小王 | 大王 / 小王 | Big / Small Joker | 大ジョーカー / 小ジョーカー | 빅 / 스몰 조커 | Большой / Малый джокер | Großer / Kleiner Joker | Grand / Petit Joker | Comodín grande / pequeño | Coringa grande / pequeno |

"王炸"按国际斗地主习惯译作 Rocket（不是 King Bomb）；"飞机"直译保留斗地主味道。

## 专名的处理原则
- **法宝名、Boss 名、成就名**多为成语 / 俗语（铁公鸡、笑面虎、天王盖地虎……）：按**意思和画面**意译，不音译；保持短（≤ 14 个拉丁字母为宜，商店卡片上 20px 标题）。
- **地主人名**：王掌柜 → Shopkeeper Wang / 王旦那（ja）…；钱员外 → Squire Qian。姓保留拼音。
- **游戏名**：主菜单 Logo「炸翻天」是书法美术字，**所有语言保留**；副标题 `menu.tagline` 在外语里带上英文名 *Zha Fan Tian*。胜利标语 `over.win`（"炸 翻 天 ！"）按语言意译。

## 牌面 / 图标上的汉字：保留还是替换
| 位置 | 字 | 决定 | 理由 |
|---|---|---|---|
| J / Q / K 牌面中心 | 侠 / 姬 / 帝 | **保留为美术** | 角标已有 J/Q/K，汉字是人物插画的一部分 |
| 大小王牌面 | 大/小 + 王 | **保留为美术** | 颜色（红/黑）区分大小王；文字说明处用 `card.jokerBig/Small` |
| 改造角标 | 金 / 朱 / 福 | **保留为美术** | 同时有颜色与形状区分（金框、红点、菱形），提示框有译名 |
| 牌背、桌面水印 | 炸 | **保留为美术** | 品牌元素 |
| 法宝图标 | 每件一个字（算、锣、炮…） | **保留为美术** | 图标即印章字；名字与描述在提示框中已翻译 |
| 秘籍 / 符图标 | 秘 / 敕 | **保留为美术** | 同上 |
| 印章（盖章动画） | 管上 / 已过 / 成就 | **按语言替换**（`seal.*`） | 传达状态信息，必须看得懂；印章文字用 TextFit 缩放 |

## 校对清单
1. 先读完本表，确认术语与地区习惯（pt-BR 是巴西葡语，es 面向全西语区）。
2. 用 `ZAN_LANG=<code> ./build/zhafantian` 跑一遍，或 `ZFT_TOUR=/tmp/shots ZAN_LANG=<code>` 自动截图。
3. 热改不用重编：`ZAN_LANG_DIR=$PWD/lang`。
4. `python3 -I ../common/platform/tools/loc.py check lang --langs all` 必须无错误。
