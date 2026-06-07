# 矢泽冷冷 (Yazawa ReiRei) - OC项目

## 角色简介

**矢泽冷冷** 是一个18岁的原创角色，以"不笑时冷酷，笑时涩气"为核心气质。

### 角色特征
- **发型**: 中短黑发，遮左眼
- **瞳色**: 蓝色，竖瞳
- **特征**: 左眼角泪痣
- **体型**: C杯，纤细

---

## 项目结构

```
yazawa_rei_rei/
├── project_info.json          # 项目元信息（角色设定、服装、参数）
├── README.md                  # 本文件
├── versions/                  # 工作流版本
│   ├── v1.0_black_seductive.json
│   ├── v1.1_black_duck_sit.json
│   ├── v1.2_black_face_fix.json
│   ├── v2.0_white_angel.json
│   ├── v2.1_white_sweet.json
│   └── v2.2_white_sheer.json
└── prompts/                   # 提示词记录
    ├── v1.0_black_seductive.md
    ├── v1.1_black_duck_sit.md
    ├── v2.0_white_angel.md
    ├── v2.1_white_sweet.md
    └── v2.2_white_sheer.md
```

---

## 版本历史

### v1.x 黑色系

| 版本 | 名称 | 风格 | 说明 |
|------|------|------|------|
| v1.0 | black_seductive | 涩气 | 半身像，赛博朋克背景 |
| v1.1 | black_duck_sit | 涩气 | 鸭子坐，展示黑丝短裤 |
| v1.2 | black_face_fix | 涩气 | 全身+FaceDetailer修脸 |

**v1.x 服装**: 黑色露肩上衣 + 黑色短裤 + 黑丝 + 黑色choker

### v2.x 白色系

| 版本 | 名称 | 风格 | 说明 |
|------|------|------|------|
| v2.0 | white_angel | 纯白天使 | 白色宽松毛衣 + 白色过膝袜 |
| v2.1 | white_sweet | 奶白甜酷 | 米白紧身上衣 + 百褶裙 |
| v2.2 | white_sheer | 透肉纯欲 | 白色吊带 + 热裤 + 透明白丝 |

**v2.x 共同点**: 白色系服装 + 白色简约别墅背景

---

## 使用指南

### 1. 选择版本
根据想要的风格选择对应的工作流文件：
- 黑色酷girl → v1.x
- 白色系 → v2.x

### 2. 修改提示词
参考 `prompts/` 文件夹中的提示词记录，根据需要调整：
- 角色特征（保持不变）
- 表情（冷酷/涩气/甜美）
- 姿势
- 服装细节

### 3. 生成图片
- 将工作流加载到ComfyUI
- 根据提示词调整参数
- 生成后保存到 `output/yazawa_rei_rei/vX.X/`

---

## 基础工作流

本项目基于以下基础模板：
- `base/base_txt2img.json` - 文生图（主要使用）
- `base/base_img2img.json` - 图生图（二次调整用）

详见 `base/README.md`

---

## 基础参数

| 参数 | 值 |
|------|-----|
| Checkpoint | plantMilkModelSuite_walnut.safetensors |
| Sampler | dpmpp_2m |
| Scheduler | karras |
| Steps | 30 |
| CFG | 7 |
| ControlNet | tile (0.65) |
| Upscale | 4x-UltraSharp |
| 尺寸 | 768x1152 |

---

## LoRA配置

| LoRA | 强度 | 用途 |
|------|------|------|
| kieed | 0.4 | 风格 |
| Artist_style_Rella | 0.4 | 画风 |
| KonyaKarasue | 0.3 | 细节 |
| Detailer_NoobAI | 0.3 | 细节增强 |
| Dramatic_Lighting | 0.3 | 光影 |

---

## 后续扩展

可以添加的新版本方向：
- 新姿势（侧躺、回眸、坐椅子等）
- 新服装（校服、礼服、睡衣等）
- 新背景（夜景、户外、咖啡厅等）
- 新季节（夏日、冬日、樱花季等）

---

*最后更新: 2026-06-07*
