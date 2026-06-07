# ComfyUI 工作流项目

## 目录结构

```
comfyui workflow/
│
├── base/                              # 基础工作流模板
│   ├── base_txt2img.json            # 文生图模板
│   ├── base_img2img.json            # 图生图模板
│   └── README.md
│
├── projects/                          # OC角色项目
│   └── yazawa_rei_rei/               # 矢泽冷冷项目
│       ├── project_info.json
│       ├── README.md
│       ├── versions/                 # 工作流版本
│       └── prompts/                  # 提示词记录
│
├── archive/                           # 开发历史备份
│   └── kafka_dev/                   # 卡芙卡项目开发版本
│       ├── *.json                   # 历史备份
│       └── README.md
│
├── output/                            # 生成图片
│   └── yazawa_rei_rei/
│
├── kafka_gguf_simplified.json        # txt2img源文件（快捷访问）
├── kafka_img2img.json                # img2img源文件（快捷访问）
├── project_dev_summary.md           # 项目开发总结
├── prompt_history.md                # 提示词历史记录
└── README.md                        # 本文件
```

---

## 快速导航

| 我想要... | 去哪里 |
|-----------|--------|
| 新建OC项目 | 复制 `base/` 到 `projects/新项目名/` |
| 生成矢泽冷冷 | `projects/yazawa_rei_rei/versions/` |
| 查看提示词 | `projects/yazawa_rei_rei/prompts/` |
| 查看卡芙卡历史 | `archive/kafka_dev/` |
| 快速访问基础工作流 | 根目录 `kafka_*.json` |

---

## 使用流程

### 新建项目
1. 复制 `base/` 到 `projects/项目名/`
2. 修改 `project_info.json`（角色设定）
3. 修改 `versions/v1.0_name.json`（工作流）
4. 记录 `prompts/v1.0_name.md`（提示词）

### 使用现有项目
1. 选择 `projects/项目名/versions/` 中的工作流
2. 加载到 ComfyUI
3. 根据需要调整参数

---

## 基础工作流

| 工作流 | 用途 | 来源 |
|--------|------|------|
| `base_txt2img.json` | 文生图 | kafka_gguf_simplified.json |
| `base_img2img.json` | 图生图 | kafka_img2img.json |

---

*最后更新: 2026-06-07*
