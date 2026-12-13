# 矢泽冷冷 · Anima 2.9B 迁移篇

> 本文档记录项目在 **Anima 2.9B（SilvermoonMix-Anima-Evolved）** 上的迁移与实验结果（2026-10-19 起）。
> SDXL 时代（plantMilk / WAI-Illustrious + 多 LoRA）的完整设定见原 `README.md`，此处不重复。

## 迁移动机

Anima 对 `@画师` 标签响应极强，纯提示词即可换画风，不必再堆 5~6 个画风/细节 LoRA。原 SDXL 工作流的"角色特征 + 涩气表情 + 服装"提示词骨架可直接沿用，只需按 Anima 规则调整写法。

## 当前环境

| 项目 | 内容 |
|------|------|
| 前端 | ComfyUI **v0.42.0**（`E:\ComfyUI`） |
| 扩散模型 | `SilvermoonMix-Anima29B-Evolved-V2.3-BF16.safetensors`（models/diffusion_models，5.84GB） |
| 文本编码器 | `qwen_3_06b_base.safetensors`（models/text_encoders，1.19GB） |
| VAE | `qwen_image_vae.safetensors`（models/vae，254MB） |
| LoRA 重映射 | [ComfyUI-Anima-28to40-Lora-Stack](https://github.com/hpoc766-afk/ComfyUI-Anima-28to40-Lora-Stack)（2B LoRA 自动映射到 2.9B，已实测） |

### 推荐参数（与 SDXL 时代差异大）

| 参数 | SDXL 时代 | **Anima 2.9B** |
|------|-----------|----------------|
| Sampler | dpmpp_2m | **euler_ancestral（Euler a）** |
| Scheduler | karras | **simple** |
| Steps | 28–30 | **24**（推荐区间 20–28） |
| CFG | 4–7 | **3** |
| ControlNet tile | 0.5–0.65 | 不需要 |
| Face/Hand Detailer | 必备 | 暂未用（模型手部已优化） |
| 尺寸 | 768×1152 / 832×1216 | **832×1216** |

## Anima 提示词规则（替代 SDXL 习惯）

1. **顺序**：`质量词 → newest/safe → 人数 → @画师 → 外貌 → 服装 → 姿势 → 场景 → 结尾一句英文自然语言`
2. **画师名前必须加 `@`**（如 `@lack`），不加几乎无效；可叠多个并用 `(name:0.6)` 调权重混画风
3. 标签用**空格**不用下划线；负面词宜短：`worst quality, low quality, score_1, score_2, score_3, ...`
4. 角色名/作品名写在画师前面；本 OC 不依赖角色标签，沿用外貌标签直出
5. 结尾补一句自然语言描述姿势和神态，动作关系表达更准

## 画师适配测试（种子 20261019 固定，v4.1 黑丝坐姿底稿）

成图：`E:\ComfyUI\output\Anima_artist_*.png`

| @画师 | 效果评价 |
|-------|----------|
| Kantoku | 五官圆甜、高光大、皮肤光泽强，整体"甜妹化" |
| LAM | 眼型锐利、时尚插画感、皮质服装光泽冷冽，最"冷艳" |
| **lack** | 冷紫色调、发丝精细、气质高级冷艳 —— **选为本项目默认画师** |
| YUG | 高对比暗色浓彩、氛围最涩；缺点是背景易出现霓虹文字 |

## LoRA 兼容性说明

- 旧 SDXL LoRA（Illustrious/NoobAI/WAI 系）**全部不可用**于 Anima
- Anima 的 2B（28 层）LoRA 可通过 28to40 插件在标准 LoRA Loader 中**自动重映射**到 2.9B，无需改工作流；建议权重 0.4~0.8
- 实测：`anima-base-1-masterpiece-v51.safetensors` @0.8 正常出图 → `E:\ComfyUI\output\Anima_lora_remap_test_00001_.png`
- Anima LoRA 资源：[Civitai Anima 生态](https://civitai.com/ecosystems/anima)（下载时认准标注 2.9B 兼容的，2B 的靠插件）

## Anima 成品图（2026-10-19，均在 `E:\ComfyUI\output\`）

| 成图 | 来源 | 说明 |
|------|------|------|
| `Anima_yazawa_reiri_00001_.png` | v4.1 黑丝坐姿（Anima 直出基准） | 无 LoRA 无画师 |
| `Anima_artist_{Kantoku,LAM,lack,YUG}_00001_.png` | v4.1 + @画师 | 画师对比四连 |
| `Anima_lora_remap_test_00001_.png` | v4.1 + 2B LoRA @0.8 | 重映射实测 |
| **`Anima_v31_lack_00001_.png`** | **v3.1 新约能天使白丝 + @lack** | **当前主图** |

### 当前主图：v3.1 新约白丝 × @lack

- 生成脚本：`C:\Users\123\Desktop\anima\gen_v31_lack.py`
- 提示词 JSON：`C:\Users\123\Desktop\anima\yazawa_reiri_v31_lack_anima_api.json`
- 正面提示词（Anima 版，源自 `prompts/v3.1_new_covenant_exusiai.md`）：

```
masterpiece, best quality, newest, safe, 1girl, solo, @lack, standing against wall, leaning against wall, one leg bent with foot on wall, hip popped to side, hands behind back, looking at viewer, seductive smile, parted lips, bedroom eyes, half-lidded gaze, blushing cheeks, japanese anime thick painting style, precise lineart, delicate coloring, young woman, 18 years old, medium short black hair, messy cool hairstyle, hair over left eye, striking blue eyes, slit pupils, mole under left eye, pale cool white skin, red tactical jacket, open jacket, half-off jacket, white dress shirt underneath, black high-waisted tactical pants, utility belt with ammo pouches, white thighhighs, white over-knee socks, black tactical boots, red flowing cape from shoulders, golden halo above head, silver choker, silver ear cuff on left ear, silver ring on right index finger, Arknights style, Laterano faction, modern luxury duplex villa, white minimalist interior, white walls, marble floor, clean background, large windows, natural lighting, soft shadows, vertical composition, portrait orientation. She leans against the white wall with one leg bent, smiling seductively at the viewer.
```

- 负面提示词：

```
worst quality, low quality, score_1, score_2, score_3, blurry, jpeg artifacts, bad anatomy, bad hands, deformed hands, extra fingers, fewer fingers, fused fingers, poorly drawn hands, bad proportions, deformed body, extra limbs, watermark, text, logo, multiple girls, duplicate, fused face, bad eyes, asymmetric eyes, ugly eyes, child, loli, black thighhighs, black stockings
```

- 与 SDXL 版 v3.1 的差异：加 `@lack` 画师、质量前缀改为 Anima 体系（`newest, safe` + score 负面）、结尾加自然语言姿势句、去掉 ControlNet/Detailer/LoRA 依赖

## 日常操作

1. 启动：`E:\ComfyUI\启动ComfyUI.bat`，浏览器开 `http://127.0.0.1:8188`（界面模板库有官方 Anima 模板 `image_anima_base_v1`）
2. 改词重跑：编辑 `C:\Users\123\Desktop\anima\*_api.json`，运行同目录生成脚本（直连本地 API）
3. 固定/更换种子：改脚本中 `"seed": 20261019`
4. 换画师：提示词 `1girl, solo,` 后替换 `@lack` 为其他画师，或叠加混画师串
5. 挂 Anima LoRA：`UNETLoader` 后插 `LoraLoaderModelOnly`（2B 自动重映射）

## 后续方向

- [ ] 试更多画师混搭（`@lack` 主 + 点缀画师 0.5~0.8）
- [ ] 下载 Anima 画风/角色 LoRA 实测（izami、meion 等）
- [ ] 把 v5.x 白丝修女绝对领域迁到 Anima
- [ ] 试 Turbo 版（ER SDE · 8–12 步 · CFG 1）提速抽卡
- [ ] 中文标签补全插件（comfyui-zh-tag-autocomplete）

---
*创建: 2026-10-19 · 默认画师 @lack · 基座 SilvermoonMix-Anima-Evolved v2.3 2.9B*
