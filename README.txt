UmaSeasonExpanded V3 (v3.0.0) — 赛马娘 Balatro 独立伴侣扩展 Mod

运行依赖：Balatro 1.0.1o-FULL + Steamodded (>=1.0.0~BETA-1814a) + CallMeJoel-UmaJokers（只读基础包，前缀 `uma`）

## V3 3.0.0 完整功能清单
- 纯 128 赛马娘小丑生态（0 原版小丑泄露）：66 张 V2 新增赛马娘 + 13 张扩展核心/重做赛马娘 + 8 张原包 WIP 重做（含珍珠合成、全普通稀有度同步、黄金巨匠比例修复）
- 40 个深度战术里程碑觉醒（18 核心马娘 + 22 V2 马娘，支持动态门槛、决胜服贴图切换与读档自动恢复）
- 4 套 V3 重做专属牌组（核心规则牌组独占，零干扰原版牌组）：
  1. 双赛道·气象牌组（`b_umax_dual_track`）：自然底注天气基底 + 5 天象非互斥叠加引擎（晴天/烈日/降雨/台风/太阳雨 + 超层整底注延续）
  2. 马娘育成牌组（`b_umax_tracen_season`）：开局 -1 小丑槽 + 觉醒门槛减半 + 1/2/3 觉醒里程碑 + 体力/彩圈赌训引擎
  3. 血脉因子牌组（`b_umax_spark_bloodline`）：开局 -1 手牌上限 + 摧毁/后代传承/血统分化全额传代与 1★→3★ 因子升星
  4. 作战赏金牌组（`b_umax_four_styles`）：无利息 + 开局 4 选 1 锁死逃/先/差/追负片作战契约令与高额赛事赏金
- 通用轻共享外围生态：6 张场地/天气消耗牌（`umax_track`）、6 张训练/休养/三女神消耗牌（`umax_training`）、2 档训练补充包（标准/超级）、4 种 1★→3★ 因子蜡封（蓝/红/绿/白）、6 张去挂机重做优惠券、4 个跳过标签

## 模块结构（共 9 个 `src/*.lua`）
- `src/core.lua`：核心状态契约、纯 128 卡池过滤、全局生命周期与概率/削弱钩子
- `src/base_reworks.lua`：8 张原包 WIP 重做、珍珠合成与黄金巨匠兼容层
- `src/jokers_legacy_13.lua`：13 张保留/重做扩展小丑
- `src/jokers_p1_p4.lua` / `src/jokers_p5_p8.lua`：66 张 V2 新增赛马娘小丑
- `src/awakening_engine.lua`：40 个战术觉醒与贴图恢复引擎
- `src/v3_weather_track.lua`：5 天象叠加引擎与 6 张场地/天气牌
- `src/v3_training_seals.lua`：体力彩圈特训、4 因子蜡封、6 张训练牌与 2 档训练包
- `src/v3_decks_peripherals.lua`：4 套 V3 牌组、4 张作战契约令、血脉传代、6 优惠券与 4 跳过标签

## 工作区约束
- 本目录为 `UmaSeasonExpanded` 唯一施工区；严禁修改 `../reference_base_mod/CallMeJoel-UmaJokers/` 中的任何文件。
- 详细设计与验收规范请参阅上级目录 `README_FOR_AI.md`、`docs/V2_JOKER_FIRST_DESIGN_BRIEF.md` 与 `docs/V3_FOUR_DECKS_AND_SYSTEMS_SPEC.md`。
