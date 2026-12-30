# GPT-6.3 Astra 四大主流视频出片管线

通过对社区近 3,000 个 GPT-6.3 Astra 真实作品（详见 [`flowith-ai/awesome-gpt-6.3-astra`](https://github.com/flowith-ai/awesome-gpt-6.3-astra) 与 [`sandbase-lab/awesome-gpt-6-3-astra`](https://github.com/sandbase-lab/awesome-gpt-6-3-astra)）的栈分布拆解，Astra 做视频已经收敛出 **4 条高度成熟的生产管线**。

```
创意需求 / 已有产品仓库
  ├── 1. UI / 营销宣传 / 口播图解 ──► Remotion 或 HyperFrames (React / HTML+GSAP) ──► MP4 / 剪映草稿
  ├── 2. 写实 3D / 建筑 / 产品转台 ──► Headless Blender (bpy / MCP) 或 Three.js   ──► Cycles/EEVEE MP4
  ├── 3. 复杂人物动作 / 电影级实拍 ──► Astra 代码渲染 Control MP4 ──► Seedance 2.5 / Veo 3.1 成片
  └── 4. 零构建单页炫技 / 算法物理 ──► 单文件 HTML (WebGL + WebAudio) ──► Playwright 无头录制 MP4
```

---

## 管线一：Web 程序化动效管线（Remotion / HyperFrames）

**最适合**：SaaS 产品发布片、GitHub PR 更新日志视频、App 演示、口播知识图解、数据图表动画。

- **双引擎对比**：
  - **[Remotion](https://www.remotion.dev/)**：基于 React + TypeScript + `useCurrentFrame()`。生态最成熟，配套 [`video-shotcraft`](https://github.com/Vincentwei1021/video-shotcraft)（150 个产品镜头配方，支持**一键导出剪映专业版可编辑草稿**）与 [`video-talkcraft`](https://github.com/Vincentwei1021/video-talkcraft)（词级配音对齐，109 张口播视觉配方）。
  - **[HyperFrames](https://github.com/heygen-com/hyperframes)**（HeyGen 开源，11.6 万 Star）：直接用原生 HTML + CSS + GSAP / Three.js / Lottie 写时间轴并渲染确定性 MP4。内置爆款神技 `/reverse-any-video`（喂入参考视频，30 分钟内用代码逆向复刻成可编辑模板）。
- **黄金作业流**：
  1. **直接在产品代码库内启动 Codex**（让 Astra 直接读取你真实的品牌色 Design Token、Logo SVG、页面真实截图与音效，绝不要让它手绘假 UI）。
  2. 先产出 `storyboard.json`（景别、起止帧号、文案、镜头运动、转场交接物）。
  3. **先写静帧布局，再加动画曲线**（确认峰值时刻排版无溢出后，再接入 `spring()` 或 GSAP Timeline）。
  4. 逐段渲染关键帧自检 → 合并配音与音效 → 输出最终 `out/final.mp4`。

---

## 管线二：3D 引擎程序化管线（Blender `bpy` / MCP / C++）

**最适合**：硬件/工业产品 3D 转台、城市与自然景观漫游、品牌吉祥物 3D 动画短片、物理光学材质展示。

- **为什么 GPT-6.3 Astra 在这条管线上断层领先**：
  在近 3,000 个社区作品中，**Blender 是出现频次最高的第一大单一工具栈**。Astra 的空间几何推理与 Python `bpy` API 熟练度大幅跃升，能够纯靠代码搭建精细网格、程序化材质节点（Shader Nodes）、三点布光与连续弧线相机轨道。
- **黄金作业流（两步迭代法，源自 OpenAI 工程师 Sharif Shameem 等实战经验）**：
  1. **Step 1 结构与相机预检**：指示 Astra 编写无头 Blender Python 脚本（`blender -b -P build_scene.py`），**先只渲染第 1 帧、中点帧、末尾帧三张低采样静帧**（或 Clay 白模通道），用 `view_image` 检查比例、穿模、主体是否在画框内、相机是否穿过物体。
  2. **Step 2 开启 Persistent Mode 持续精修**：确认机位无误后，开启 `/persistent` 给它 1–4 小时预算：「反复渲染检视帧、优化程序化材质细节、体积光与阴影真实感，直到达到照片级质感，最后全帧序列渲染并用 `ffmpeg` 压制 4K60 MP4」。
- **代表标杆**：[`w1379/Edinburgh-Through-the-Lens`](https://github.com/w1379/Edinburgh-Through-the-Lens)（结合街道地图与 LiDAR 高程数据在 Blender 重建雨后爱丁堡 44 秒短片）、[`systoai-design/astra-animation`](https://github.com/systoai-design/astra-animation)（97.5 秒 3D 品牌电影）。

---

## 管线三：代码运动预演（Previz）→ 生成式视频管线

**最适合**：高速跑酷、武打剑戟、多机位连续环绕运镜、复杂角色表演等「纯代码画不写实、纯文生视频控不住机位」的镜头。

- **核心原理**：
  生成式视频模型（如 Seedance 2.5、Veo 3.1、Kling 4.5、Runway）最大的痛点是**机位轨迹与节奏不可控**。创作者（以 `@Kashiko_AIart`、`@Naonekozamurai` 等为代表）用 GPT-6.3 Astra 在 Remotion + WebGL 或 Blender 里用极简几何替身（胶囊体人物 + 方块场景）写出**物理落地、帧精确的 15 秒运动预演（Control MP4）**，再喂给视频大模型做风格化重绘。
- **交接关键技巧**：
  喂给下游视频模型时，**必须明确授权模型修正几何替身的僵硬姿态**（否则生成模型会死板照抄火柴人的机械动作）——直接复用 [`03-prompts/production-prompts.md`](./../03-prompts/production-prompts.md) 中的「Seedance 运动参考交接指令」。

---

## 管线四：单文件自包含 HTML → 无头录制管线

**最适合**：快速社交媒体炫技短片、Three.js / Shader 粒子视觉、物理仿真科普、算法可视化、带 WebAudio 合成配乐的独立短片。

- **核心优势**：零构建依赖、单次请求直出（利用 Astra `128,000` 输出上限，一个 `astra.html` 内联全部 Three.js 逻辑、程序化贴图与 WebAudio 合成器音效）。
- **录制闭环**：
  使用本仓库自带的 [`scripts/record-html-to-mp4.mjs`](../scripts/record-html-to-mp4.mjs)（基于 Playwright + FFmpeg），指定固定时长与 1920×1080 分辨率即可无头录制出帧率稳定的 H.264 MP4。
