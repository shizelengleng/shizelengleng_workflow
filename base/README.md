# 基础工作流模板

本文件夹存放基础工作流模板，作为新项目的起点。

---

## 文件说明

| 文件 | 类型 | 用途 |
|------|------|------|
| `base_txt2img.json` | txt2img | 文生图基础模板 |
| `base_img2img.json` | img2img | 图生图基础模板 |

---

## base_txt2img.json

**来源**: kafka_gguf_simplified.json

**流程**:
```
Checkpoint → LoRA链(5x) → 正面/负面提示词 → KSampler生成 → ControlNet精修 → 4x放大 → 保存
```

**特点**:
- 5层LoRA堆叠
- ControlNet Tile精修
- 4x-UltraSharp放大
- 适合从零开始生成角色

**基础参数**:
- Sampler: dpmpp_2m
- Scheduler: karras
- Steps: 30
- CFG: 7
- 尺寸: 768x1152 (竖版)

---

## base_img2img.json

**来源**: kafka_img2img.json

**流程**:
```
加载图片 → KSampler图生图 → ControlNet精修 → 保存
```

**特点**:
- 基于现有图片进行修改
- 适合调整姿势、换装、换背景
- 保持原图构图的同时改变细节

**适用场景**:
- 从txt2img生成的图进行二次调整
- 换服装/换背景
- 姿势微调

---

## 使用方法

### 新建项目（txt2img）
1. 复制 `base_txt2img.json`
2. 修改正面提示词（角色设定+姿势+服装+背景）
3. 保存到 `projects/项目名/versions/v1.0_name.json`
4. 记录提示词到 `projects/项目名/prompts/v1.0_name.md`

### 新建项目（img2img）
1. 先用txt2img生成基础图
2. 复制 `base_img2img.json`
3. 加载基础图
4. 修改提示词进行二次生成

---

*最后更新: 2026-06-07*
