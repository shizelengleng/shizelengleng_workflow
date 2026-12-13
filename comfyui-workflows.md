# ComfyUI 热门工作流参考资源

> 整理时间：2026-06-09
> 用途：生图工作流开发参考

---

## 一、工作流合集（推荐入门）

### 1. Yolain's ComfyUI Workflows（GitHub 2.1k stars）
- **地址**：https://github.com/yolain/ComfyUI-Yolain-Workflows
- **依赖节点**：comfyui-easy-use
- **B站教程**：https://space.bilibili.com/1840885116

| 分类 | 工作流 |
|------|--------|
| 基础 | 文生图、图生图、节点束输入/输出/编辑、通配符与风格提示词 |
| 基础 | ControlNet、细节修复、XY对比、单项对比、图像反推提示词 |
| 进阶 | IPAdapter（风格迁移）、InstantID（人脸迁移） |
| 实用 | 角色一致性 |

### 2. 中文工作流集（cnb.cool）
- **地址**：https://cnb.cool/comfyui_HZB/ComfyUI-workflow

| 分类 | 工作流 |
|------|--------|
| 图像生成 | Cascade 标准工作流、Cascade 重绘、cosXL 编辑版 |
| 图像放大与增强 | SUPIR 模型放大（高质量） |
| 视频制作 | 图生视频等 |

---

## 二、生产级模板

### 3. 5 套生产级工作流模板（2026）
- **地址**：https://dibi8.com/zh/resources/ai-tools/comfyui-workflow-2026-5-production-templates/

覆盖场景：
- 文生图（txt2img）
- 局部重绘（inpainting）
- 图像放大（upscale）
- 视频生成
- 角色一致性

### 4. 腾讯云：一键高清商业出图工作流
- **地址**：https://cloud.tencent.com/developer/article/2673375

解决痛点：
- 细节模糊
- 构图失衡
- 高清放大失真
- 风格不统一

---

## 三、系统教程

### 5. 20 个必备工作流（入门到精通）
- **地址**：https://routerpark.com/pt/blog/comfyui-workflows-guide-2025

### 6. ComfyUI 官方文档 - 图生图
- **地址**：https://docs.comfy.org/zh/tutorials/basic/image-to-image

适用场景：
- 风格转换（写实 → 艺术）
- 线稿转写实
- 图像修复
- 老照片着色

### 7. B站视频教程
- **地址**：https://www.bilibili.com/video/BV1av14BVE8L/

内容：
- 图生视频工作流
- Wan2.2 视频制作
- 零基础到精通（2026版）

---

## 四、Flux 专项

### 8. Flux 图生图工作流教程
- **地址**：https://www.youtube.com/watch?v=uPtLWAzTBkE

结合遮罩工具进行局部修改与物件移除，保留图片整体结构。

---

## 五、常用工作流类型速查

| 类型 | 说明 | 关键节点 |
|------|------|----------|
| 文生图 | 从提示词生成图像 | CheckpointLoader → CLIPTextEncode → KSampler → SaveImage |
| 图生图 | 基于参考图变换 | 在文生图基础上加 LoadImage + 图像编码 |
| 局部重绘 | 只修改指定区域 | InpaintModel条件 + 遮罩（Mask） |
| ControlNet | 姿态/边缘/深度控制 | ControlNetLoader → ApplyControlNet |
| IPAdapter | 风格迁移 | IPAdapterModelLoader → ApplyIPAdapter |
| InstantID | 人脸一致性 | InstantIDModelLoader + 面部参考图 |
| 图像放大 | 提升分辨率 | UpscaleModelLoader → ImageUpscaleWithModel |
| 图生视频 | 静态图 → 动态视频 | AnimateDiff / Wan2.2 等视频模型 |

---

## 六、关键模型与 Checkpoint

| 模型 | 用途 | 备注 |
|------|------|------|
| SDXL | 高质量文生图 | 主流底模 |
| Flux | 新一代文生图 | 效果好，推荐 |
| Cascade | 分阶段生成 | 适合精细控制 |
| Wan2.2 | 视频生成 | ComfyUI 已支持 |
| SUPIR | 图像放大 | 高质量放大 |
| ControlNet | 结构控制 | 多种预处理器 |
| IPAdapter | 风格/内容迁移 | 配合 CLIP 使用 |
