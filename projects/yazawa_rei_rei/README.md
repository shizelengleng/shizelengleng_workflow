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
│   ├── v1.5_mostima_cosplay.json
│   ├── v1.5_the_better.json
│   ├── v2.0_white_angel.json
│   ├── v2.1_white_sweet.json
│   ├── v2.2_white_sheer.json
│   ├── v3.0_urban_tactical.json
│   ├── v3.1_new_covenant_exusiai.json
│   ├── v3.2_new_covenant_exusiai_face_detail.json
│   ├── v3.3_new_covenant_exusiai_hand_detail.json
│   ├── v3.4_new_covenant_exusiai_hand_detailer.json
│   ├── v3.5_new_covenant_over_shoulder.json
│   ├── v3.6_new_covenant_over_shoulder_face.json
│   ├── v3.61_new_covenant_chin_rest.json
│   ├── v4.0_black_lace_seductive.json
│   ├── v4.1_black_lace_seated_legs.json
│   └── v5.0_wai_seated_legs.json
    └── v5.1_open_eyes_seated_legs.json
    └── v5.2_white_nun_zettai.json
└── prompts/                   # 提示词记录
    ├── v1.0_black_seductive.md
    ├── v1.1_black_duck_sit.md
    ├── v1.5_mostima_cosplay.md
    ├── v1.5_the_better.md
    ├── v2.0_white_angel.md
    ├── v2.1_white_sweet.md
    ├── v2.2_white_sheer.md
    ├── v3.0_urban_tactical.md
    ├── v3.1_new_covenant_exusiai.md
    ├── v3.2_new_covenant_exusiai_face_detail.md
    ├── v3.3_new_covenant_exusiai_hand_detail.md
    ├── v3.4_new_covenant_exusiai_hand_detailer.md
    ├── v3.5_new_covenant_over_shoulder.md
    ├── v3.6_new_covenant_over_shoulder_face.md
    ├── v3.61_new_covenant_chin_rest.md
    ├── v4.0_black_lace_seductive.md
    ├── v4.1_black_lace_seated_legs.md
    └── v5.0_wai_seated_legs.md
    └── v5.1_open_eyes_seated_legs.md
    └── v5.2_white_nun_zettai.md
```

---

## 版本历史

### v1.x 黑色系

| 版本 | 名称 | 风格 | 说明 |
|------|------|------|------|
| v1.0 | black_seductive | 涩气 | 半身像，赛博朋克背景 |
| v1.1 | black_duck_sit | 涩气 | 鸭子坐，展示黑丝短裤 |
| v1.2 | black_face_fix | 涩气 | 全身+FaceDetailer修脸 |
| v1.5 | mostima_cosplay | 莫斯提马Cosplay | 蓝色军装+白衬衫+蓝色领带+金色光环+枪 |
| v1.5 the better | mostima_cosplay_better | 莫斯提马Cosplay+FaceDetailer+HandDetailer | v1.5基础上增加FaceDetailer面部增强+Hand Detailer手部增强+手部LoRA |

**v1.x 服装**: 黑色露肩上衣 + 黑色短裤 + 黑丝 + 黑色choker（v1.5为莫斯提马蓝色军装）

### v2.x 白色系

| 版本 | 名称 | 风格 | 说明 |
|------|------|------|------|
| v2.0 | white_angel | 纯白天使 | 白色宽松毛衣 + 白色过膝袜 |
| v2.1 | white_sweet | 奶白甜酷 | 米白紧身上衣 + 百褶裙 |
| v2.2 | white_sheer | 透肉纯欲 | 白色吊带 + 热裤 + 透明白丝 |

**v2.x 共同点**: 白色系服装 + 白色简约别墅背景

### v3.x 战术/联名系

| 版本 | 名称 | 风格 | 说明 |
|------|------|------|------|
| v3.0 | urban_tactical | 城市战术 | 红色机能夹克 + 黑色短裤 |
| v3.1 | new_covenant_exusiai | 新约能天使复刻 | 红色战术夹克 + 白色过膝袜 + 红色披风 + 金色光环 |
| v3.2 | new_covenant_exusiai_face_detail | 新约能天使+面部增强 | v3.1基础上增加FaceDetailer |
| v3.3 | new_covenant_exusiai_hand_detail | 新约能天使+手部增强 | v3.2基础上增加手部LoRA（6链） |
| v3.4 | new_covenant_exusiai_hand_detailer | 新约能天使+手部Detailer | v3.3基础上增加Hand Detailer（YOLO检测重绘） |
| v3.5 | new_covenant_over_shoulder | 新约能天使+回眸半身像 | v3.4基础上改姿势为回眸，半身像构图 |
| v3.6 | new_covenant_over_shoulder_face | 新约能天使+回眸+FaceDetailer | v3.2工作流（5LoRA），回眸半身像构图 |
| v3.61 | new_covenant_chin_rest | 新约能天使+托腮+FaceDetailer | v3.2工作流（5LoRA），托腮半身像构图 |

### v4.x 黑色蕾丝系

| 版本 | 名称 | 风格 | 说明 |
|------|------|------|------|
| v4.0 | black_lace_seductive | 黑丝低胸涩气 | 黑色蕾丝束身衣 + 黑丝吊带 + 暗色酒吧背景（半身像） |
| v4.1 | black_lace_seated_legs | 黑丝坐姿展腿 | 坐吧台高脚凳，交叉腿，展示吊袜带 |

**v4.x 特点**: 深 V 低胸 + 黑色蕾丝丝袜 + 吊袜带 + 暗色氛围灯光

### v5.x WAI-Illustrious 升级

| 版本 | 名称 | 风格 | 说明 |
|------|------|------|------|
| v5.0 | wai_seated_legs | WAI色彩升级 | 换 WAI-illustrious-SDXL v17 + anatomy LoRA + 分辨率提升至 832x1216 |
| v5.1 | open_eyes_seated_legs | 双眼露出版 | 发型改为露出双眼，面部细节增强 |
| v5.2 | white_nun_zettai | 白丝修女绝对领域 | 白色修女服 + 白丝 + 哥特教堂背景 + 跪姿 |

**v5.x 特点**: WAI 模型色彩更鲜艳、全身比例更准确、832x1216 高分辨率、anatomy_helper LoRA 修正解剖

**v3.x 特点**: 明日方舟风格 + FaceDetailer 面部细节增强（v3.2起）+ 手部 LoRA（v3.3起）+ Hand Detailer（v3.4起）

---

## 使用指南

### 1. 选择版本
根据想要的风格选择对应的工作流文件：
- 黑色酷girl → v1.x
- 白色系 → v2.x
- 战术/明日方舟 → v3.x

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

| 参数 | v1.x-v3.x | v5.0 (WAI) |
|------|-----------|------------|
| Checkpoint | plantMilkModelSuite_walnut | **waiIllustriousSDXL_v170** |
| Sampler | dpmpp_2m | dpmpp_2m |
| Scheduler | karras | karras |
| Steps | 30 | **28** |
| CFG | 7 | **4** |
| ControlNet | tile (0.65) | tile (**0.5**) |
| Upscale | 4x-UltraSharp | 4x-UltraSharp |
| FaceDetailer | denoise 0.4, guide_size 384 | denoise **0.3**, guide_size **512** |
| 尺寸 | 768x1152 | **832x1216** |

---

## LoRA配置

### v1.x-v3.x (plantMilkModelSuite)

| LoRA | 强度 | 用途 |
|------|------|------|
| kieed | 0.4 | 风格 |
| Artist_style_Rella | 0.4 | 画风 |
| KonyaKarasue | 0.3 | 细节 |
| Detailer_NoobAI | 0.3 | 细节增强 |
| Dramatic_Lighting | 0.3 | 光影 |
| detailed_hand_focus_style_illustriousXL_v1.1 | 0.5 | 手部细节（v3.3起） |

### v5.0 (WAI-Illustrious)

| LoRA | 强度 | 用途 |
|------|------|------|
| kieed_style_v1.0 | 0.35 | 风格 |
| rellarei_character_v1.0 | 0.35 | 角色一致性 |
| KonyaKarasue | 0.3 | 细节 |
| Dramatic_Lighting | 0.3 | 光影 |
| anatomy_helper.safetensors | 0.35 | 解剖/全身比例 |
| face_adjust.safetensors | 0.4 | 面部细节增强 |

---

## 后续扩展

可以添加的新版本方向：
- 新姿势（侧躺、回眸、坐椅子等）
- 新服装（校服、礼服、睡衣等）
- 新背景（夜景、户外、咖啡厅等）
- 新季节（夏日、冬日、樱花季等）
- 面部增强版（为旧版本追加 FaceDetailer 流程）
- 手部增强版（为旧版本追加手部 LoRA）

---

*最后更新: 2026-08-11*
