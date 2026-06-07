# ComfyUI 动漫角色生成工作流 — 项目开发总结

## 1. 项目概述

| 项目 | 详情 |
|------|------|
| 目标 | 基于 IP-Adapter + LoRA 的动漫角色图生图/文生图工作流 |
| 硬件 | RTX 5060 Laptop GPU (8GB VRAM), 32GB RAM |
| ComfyUI 路径 | `E:\ComfyUI` |
| 工作流文件 | `kafka_img2img.json` (当前活跃) |
| 备份文件 | `kafka_txt2img_final.json`, `kafka_img2img_backup_v10/v13/v14_controlnet.json` |

---

## 2. 最终工作流架构

```
Checkpoint (plantMilkModelSuite_walnut)
    ├─ MODEL → IPAdapterUnifiedLoader (PLUS high strength)
    │           ├─ MODEL ──→ IPAdapterAdvanced (ref image, style_transfer, 0.65)
    │           │               └─ MODEL → LoRA ×5 → KSampler → VAEDecode → ESRGAN 4x → Save
    │           └─ IPADAPTER ─┘
    ├─ CLIP ─────────────────────→ LoRA chain → Positive/Negative Prompt → KSampler
    └─ VAE ─────────────────────────────────────────────────────────────→ VAEDecode
```

### 核心节点配置

| 节点 | 参数 |
|------|------|
| EmptyLatentImage | 832×1216 (竖版半身), batch=1 |
| KSampler | euler, CFG 3.5, 30 steps, denoise 1.0 |
| IPAdapter | style_transfer, weight 0.65, V only |
| Upscale | 4x-UltraSharp (ESRGAN) |
| LoRA ×5 | kieed(0.4) → Rella(0.4) → KonyaKarasue(0.3) → Detailer_NoobAI(0.3) → Dramatic_Lighting(0.3) |

---

## 3. 开发历程

### 第一阶段：基础构建 (V1-V6)
- **V1**: 初始 txt2img，紫发琥珀眼角色，天空漂浮场景
- **V2-V3**: 切换厚涂风格，添加 ControlNet Tile，精简提示词
- **V4-V5**: 尝试中文提示词 → 恢复英文，新中式雨天樱花场景
- **V6**: 确立半身构图 + 三分线定位

### 第二阶段：IP-Adapter 集成 (V7-V9)
- **V7**: 首次引入 IP-Adapter img2img 模式
- **V8-V9**: 毕业 JK 主题，晚霞场景

### 第三阶段：风格探索 (V10-V12)
- **V10**: Time Magazine 封面风格，未来学院风
- **V11-V12**: 简化提示词，切换竖版构图 (832×1216)

### 第四阶段：最终定版 (V13-V16)
- **V13-V14**: 轻小说女主图书馆场景，含 ControlNet 版本
- **V15-V16**: 移除 ControlNet，txt2img + IP-Adapter 最终版

---

## 4. 关键问题与解决方案

### 4.1 IPAdapter 类型不匹配
**错误**: `clip_vision, received_type(IPADAPTER) mismatch input_type(CLIP_VISION)`

**原因**: IPAdapterUnifiedLoader 的第二个输出是 `IPADAPTER` 类型（CLIP Vision 已内嵌），不是 `CLIP_VISION`

**解决**: 移除 clip_vision 输入连接，直接使用 IPADAPTER 输出

### 4.2 IPAdapter Widget 值顺序错误
**错误**: `could not convert string to float: 'style_transfer'`

**原因**: widgets_values 顺序应为 `[weight, weight_type, combine_embeds, start_at, end_at, embeds_scaling]`，原顺序反了

**解决**: 
```json
// 错误
["style_transfer", 0.65, "V only", 0.0, 1.0]
// 正确
[0.65, "style transfer", "average", 0.0, 1.0, "V only"]
```

### 4.3 ComfyUI Manager 安装路径
**问题**: 系统 Python 安装的 manager 不被 ComfyUI 识别

**解决**: 使用 ComfyUI 自带 venv 安装
```bash
E:\ComfyUI\venv\Scripts\python.exe -m pip install -r E:\ComfyUI\manager_requirements.txt
```

### 4.4 VRAM 不足导致卡顿/画面崩坏
**现象**: 生成极慢，画面损坏，随机种子无效

**原因**: 总模型占用 ~12GB vs 8GB VRAM，动态加载频繁交换

**解决**: 
- 移除 ControlNet Tile (~2.4GB)
- 从双 KSampler 简化为单 KSampler
- 最终模型链: Checkpoint + IPAdapter + 5x LoRA ≈ 8-9GB

### 4.5 发饰跑到脸上
**解决**: 在负面提示词中添加
```
flower on face, hair accessory on face, accessory on face, object covering face
```

---

## 5. 提示词演变 (V13-V16 最终版)

### 正面提示词
```
masterpiece, best quality, high resolution, absurdres, 1girl, solo, upper body,
light novel illustration, young girl, long black straight hair,
small white flower ornament in hair, quiet thoughtful expression,
dark almond eyes, natural expression, wearing oversized knit sweater over school uniform,
sitting by window in library, holding book against chest,
warm window light on face, bookshelves in background,
dust motes in sunlight, peaceful studious atmosphere, soft warm tones
```

### 负面提示词
```
worst quality, low quality, blurry, bad anatomy, bad hands, deformed hands,
extra fingers, fewer fingers, fused fingers, mutated hands, poorly drawn hands,
malformed hands, bad proportions, deformed body, extra limbs, watermark, text, logo,
multiple girls, conjoined, duplicate, jpeg artifacts, crowded, cluttered,
flower on face, hair accessory on face, accessory on face, object covering face
```

---

## 6. 文件清单

| 文件 | 用途 |
|------|------|
| `kafka_img2img.json` | 当前活跃工作流 (txt2img + IP-Adapter) |
| `kafka_txt2img_final.json` | 最终版备份 |
| `kafka_img2img_backup_v10.json` | 竖版构图前备份 |
| `kafka_img2img_backup_v13.json` | ControlNet 移除前备份 |
| `kafka_img2img_backup_v14_controlnet.json` | ControlNet 版本备份 |
| `prompt_history.md` | 提示词版本记录 |
| `project_dev_summary.md` | 本文件 |

---

## 7. 已知限制

1. **手部融合**: 双手有时会融合在一起，用户接受当前效果
2. **VRAM 瓶颈**: 8GB VRAM 限制了可同时加载的模型数量
3. **无 ControlNet**: 移除后失去了精确姿态控制能力

---

## 8. 后续可选方向

- [ ] 安装 cv2 以启用 Impact Pack 的 FaceDetailer/HandDetailer
- [ ] 尝试更多场景主题的提示词
- [ ] 探索 ControlNet OpenPose 以改善姿态控制 (需评估 VRAM 影响)
- [ ] 测试不同 IPAdapter 权重 (0.5-0.8) 对角色一致性的影响
