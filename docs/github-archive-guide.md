# 项目文件推 GitHub 存储 + 本地清理操作指南

> 适用场景：本地有一批已完成/不再频繁修改的项目文件（工作流、文档、素材整理等），希望推到 GitHub 做云端存储，确认安全后清理本地。
>
> 实例来源：ComfyUI 工作流仓库 `shizelengleng/shizelengleng_workflow`（2026-12 实操验证）。
> 其他项目照此清单执行即可。

---

## 一、总览

```
检查敏感信息 → 确认远程仓库 → 暂存 & 提交 → 推送 → 远程核验 → 本地清理（可选）
```

**原则：先推送、核验无误、再删除。删除是不可逆操作，永远放在最后一步。**

---

## 二、推送前检查

### 1. 扫描敏感信息（必做）

在项目目录内搜索以下关键词，命中则先处理（删除或改用环境变量）：

```
api_key / api-key / secret / token / password / credential / Authorization / Bearer
```

常见风险文件：

- `.env`、`credentials.json`、`settings.local.json`
- 含私钥的 SSH 配置、云服务 AK/SK
- 工作流 JSON 里手填的 webhook URL、在线 API 地址（含 key 的 query 参数）

> 本次实操：全部扫描未命中，可安全推送。

### 2. 确认远程仓库

```bash
git remote -v          # 确认 origin 指向正确的 GitHub 仓库
git status -sb         # 确认当前分支及与远程的同步状态
git ls-remote --heads origin   # 确认远程可达、分支存在
```

尚未初始化仓库时：

```bash
git init
git remote add origin git@github.com:<用户名>/<仓库名>.git
```

> SSH 方式（`git@github.com:...`）需本机已配置 GitHub SSH key；未配置可改用 HTTPS 地址。

### 3. 确认要推的内容

```bash
git status --short     # 列出未跟踪/已修改文件，逐类确认无遗漏、无多余
```

注意命名不直观的文件（本次实操中 `kafka.json` 实际是 ComfyUI 工作流，而非 Apache Kafka 配置），推送前打开确认内容。

---

## 三、提交与推送

```bash
# 1. 暂存（建议先看清单再执行）
git add -A
git status --short

# 2. 提交（写清本次内容）
git commit -m "Add <项目/内容简述>"

# 3. 推送
git push origin main
```

提交信息建议格式：`Add/Update/Remove + 内容范围`，方便日后在 GitHub 历史中检索。

---

## 四、远程核验（删除本地前必做）

```bash
git fetch origin
git status -sb              # 应显示 main...origin/main，且无 ahead/behind
git diff main origin/main   # 应无输出（完全一致）
git log origin/main --oneline -3   # 确认最新 commit 已在远程
git ls-tree -r --name-only origin/main   # 抽查关键文件是否在列
```

同时建议在浏览器打开 GitHub 仓库页面，肉眼确认文件和内容完整。

**全部通过后，才进入本地清理。**

---

## 五、本地清理（二选一）

| 方式 | 操作 | 效果 | 适用 |
|------|------|------|------|
| **整个文件夹删除** | 直接删除项目根目录 | 真正释放空间；以后 `git clone` 拉回 | 纯云端存储，本地不再需要 |
| **仅删除工作文件** | 删除内容目录、保留 `.git` | **不省空间**（文件仍在 git 历史）；仓库会显示大量 deleted | 不推荐 |

恢复时：

```bash
git clone git@github.com:<用户名>/<仓库名>.git
# 或 HTTPS：
git clone https://github.com/<用户名>/<仓库名>.git
```

---

## 六、可复用检查清单

复制到其他项目，逐项打勾：

- [ ] 敏感信息扫描通过（api_key / token / password / .env 等）
- [ ] `git remote -v` 指向正确仓库，`git ls-remote` 可达
- [ ] `git status` 内容确认：该推的都在、不该推的没有
- [ ] `git add` → `git commit`（信息清晰）→ `git push`
- [ ] `git diff main origin/main` 为空，`git log origin/main` 含新 commit
- [ ] GitHub 网页端肉眼核验文件完整
- [ ] （可选）本地清理：确认上述全部通过后，再删除本地文件夹

---

## 七、注意事项

1. **公开仓库**尤其要过敏感信息扫描；私有仓库同样建议扫描，避免日后转公开时泄露。
2. **大文件**：单文件超过 100MB 会被 GitHub 拒绝；模型权重（`.safetensors`、`.ckpt` 等）不要进 git，用 [Git LFS](https://git-lfs.com/) 或网盘/模型站链接代替（本仓库 README 已有模型下载链接参考）。
3. **删除本地 ≠ 删除远程**：GitHub 上的副本不会受本地删除影响。
4. **误删补救**：只要 push 成功，任何本地删除都可恢复；真正不可逆的是删除远程仓库或强推覆盖历史。
