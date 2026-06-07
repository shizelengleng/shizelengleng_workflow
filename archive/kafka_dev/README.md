# 卡芙卡 (Kafka) 工作流开发历史

本文件夹存放卡芙卡项目开发过程中的备份版本。

---

## 文件列表

| 文件 | 版本 | 日期 | 说明 |
|------|------|------|------|
| `kafka.json` | 初版 | 2025-11-14 | 原始工作流 |
| `kafka_gguf_simplified_v1.json` | v1 | 2025-06-05 | txt2img简化版v1 |
| `kafka_img2img_v1.json` | v1 | 2025-06-05 | img2img初版 |
| `kafka_img2img_backup_v10.json` | v10 | 2025-06-05 | img2img备份v10 |
| `kafka_img2img_backup_v13.json` | v13 | 2025-06-06 | img2img备份v13 |
| `kafka_img2img_backup_v14_controlnet.json` | v14 | 2025-06-06 | img2img+ControlNet版 |
| `kafka_txt2img_final.json` | final | 2025-06-06 | txt2img最终版 |
| `img2img_workflows.json` | - | 2025-06-03 | img2img工作流集合 |

---

## 最终版本（已归档到 base/）

- `base/base_txt2img.json` ← 基于 kafka_gguf_simplified.json
- `base/base_img2img.json` ← 基于 kafka_img2img.json

---

## 版本演进

```
txt2img:
kafka.json → kafka_gguf_simplified_v1.json → kafka_gguf_simplified.json → base_txt2img.json

img2img:
kafka_img2img_v1.json → v10 → v13 → v14_controlnet → kafka_img2img.json → base_img2img.json
```

---

*归档日期: 2026-06-07*
