# UmaSeasonExpanded 像素立绘与全资产一键换图指南

本扩展包采用「原图目录 + 自动打包管线」方案：您无需修改任何 Lua 代码，只需把单张图片放入 `assets/raw_sprites/` 对应目录，运行一次 Python 打包脚本即可自动生成游戏所需的全部 `1x` / `2x` 图集。

---

## 1. 目录结构（共 60 张静态原图）

所有槽位映射均定义在 `assets/raw_sprites/manifest.json` 中：

| 子目录 | 数量 | 目标图集 | 1x / 2x 单格尺寸 | 自动后处理效果 |
|---|---|---|---|---|
| `jokers/` | 17 张 | `umax_jokers.png` | `71x95` / `142x190` | 自动去底裁边 + Balatro 圆角卡框；4 张 `_awake` 觉醒态自动叠加金色粒子描边 |
| `consumables/` | 12 张 | `umax_consumables.png` | `71x95` / `142x190` | 自动叠加场地维护/训练养成主题卡框 |
| `vouchers/` | 6 张 | `umax_vouchers.png` | `71x95` / `142x190` | 自动叠加票券缺口与 1阶银边 / 2阶金箔边 |
| `backs/` | 4 张 | `umax_backs.png` | `71x95` / `142x190` | 自动叠加复古牌背双框 |
| `boosters/` | 2 张 | `umax_boosters.png` | `71x95` / `142x190` | 自动叠加补充包压边与闪膜高光 |
| `seals/` | 4 张 | `umax_seals.png` | `71x95` / `142x190` | 自动按 Balatro 蜡封标准坐标贴于透明卡面右下角 |
| `tags/` | 4 张 | `umax_tags.png` | `34x34` / `68x68` | 自动叠加跳过标签菱形/盾牌描边 |
| `blinds/` | 10 张 | `umax_blinds.png` | `34x34 x21帧` / `68x68 x21帧` | 自动嵌入圆形盲注筹码并合成 21 帧发光呼吸循环动画条 (`714x340` / `1428x680`) |
| `modicon/` | 1 张 | `modicon.png` | `34x34` / `68x68` | 自动缩放并叠加 UMA+ 边框 |

---

## 2. 原图格式建议

- **格式**：推荐透明底 `.png`（也支持纯白/纯绿/纯黑等纯色背景，脚本会自动通过边缘连通泛洪去底并裁切透明留白）。
- **命名**：严格与 `manifest.json` 中的 `raw_path` 一致（例如 `jokers/j_umax_suzuka.png`、`jokers/j_umax_suzuka_awake.png`）。
- **分辨率**：任意正方形或竖版分辨率均可，脚本会保持原图比例并使用最近邻插值（`Image.NEAREST`）缩放，保留像素锐利度。
- **缺省兜底**：任意原图暂缺时，脚本会自动绘制高辨识度的程序化像素兜底图，不会出现黑块或尺寸越界。

---

## 3. 一键重新打包

在 `UmaSeasonExpanded` 目录下运行：

```powershell
py tools/build_atlases.py
```

可选参数：
- `py tools/build_atlases.py --atlas umax_jokers`：仅重建指定图集。
- `py tools/build_atlases.py --no-frame-jokers`：若您放入的已经是自带完整 Balatro 卡框的成品立绘，可关闭自动卡框叠加。

运行完毕后脚本会自动校验全部 `assets/1x/*.png` 与 `assets/2x/*.png` 的像素宽高是否严格符合 Steamodded 规范。
