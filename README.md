# Awesome GPT-6.3 Astra Video (`Codex $200 Pro` 实战指南与资源全集)

> **核心认知：GPT-6.3 Astra 不是传统的「文生视频抽卡黑盒」，而是「会写代码、会调 3D/动效引擎、会看画面听声音自检的自主导演」。**
>
> OpenAI 官方刷屏的 *“Made by Astra”* 发布片，正是 Astra 在 **Codex** 里通过编写代码（Remotion / HyperFrames / Blender Python / WebGL / FFmpeg）、开启 **Persistent Mode（持久推理模式）** 连续多轮渲染并自我审片剪辑完成的。

本仓库专为订阅了 **ChatGPT Pro ($200/月) + Codex** 的创作者与开发者整理，涵盖经过交叉验证的 **核心工作流、必装 Agent Skills、原版高分 Prompts、开源仓库、在线平台** 以及开箱即用的辅助脚本。

---

## 目录导航

| 模块 | 内容定位 | 核心解决的问题 |
|---|---|---|
| **[01-workflows](./01-workflows/codex-pro-setup.md)** | [Codex Pro 配置](./01-workflows/codex-pro-setup.md) · [四大出片管线](./01-workflows/four-pipelines.md) · [去 AI 味与帧级 QA](./01-workflows/anti-slop-qa.md) | `$200` 额度怎么跑满？Persistent Mode 怎么开？选哪条技术栈出片？ |
| **[02-skills](./02-skills/README.md)** | [Top 20 必装视频 Skills & MCP](./02-skills/README.md) · [视频仓库 `AGENTS.md` 模板](./02-skills/codex-agents-template.md) | 装哪些 Skill 能让 Astra 从「PPT 淡入卡片」直接进化到「工作室级成片」？ |
| **[03-prompts](./03-prompts/prompt-engineering-7-rules.md)** | [7 大提示词铁律](./03-prompts/prompt-engineering-7-rules.md) · [10 套原版生产级 Prompts](./03-prompts/production-prompts.md) · [Persistent 任务书模板](./03-prompts/persistent-brief-templates.md) | 为什么别人能一次成片？怎么写帧精确契约与 2–12 小时无人值守 Brief？ |
| **[04-ecosystem](./04-ecosystem/repositories.md)** | [25+ 核心 GitHub 仓库](./04-ecosystem/repositories.md) · [必看网站、官方文档与画廊](./04-ecosystem/websites-and-guides.md) | 去哪抄现成镜头代码、看 2,900+ 社区真实案例与多模型同题对比？ |
| **[scripts](./scripts/AGENTS.md)** | [`install-video-skills.sh`](./scripts/install-video-skills.sh) · [`record-html-to-mp4.mjs`](./scripts/record-html-to-mp4.mjs) · [`verify-video.sh`](./scripts/verify-video.sh) | 一键配齐本地 Skills、把单页 HTML 录成 1080p60 MP4、给 Agent 提供自动验收器 |

---

## 5 分钟快速上手（Codex `$200` Pro 首日必做）

### 1. 升级 Codex CLI 至 `0.178.0+`
`gpt-6.3-astra` 从 Codex CLI `v0.177.3` 起成为默认模型，而 **`/goal` 与 `/persistent`（持久模式）需 `v0.178.0+`**：

```bash
# 检查当前版本（若低于 0.178.0 务必先升级）
codex --version

# 原生独立安装包一键自升级（推荐）
codex update
# 若通过包管理器安装，也可使用 npm / Homebrew:
# npm install -g @openai/codex@latest  或  brew upgrade codex
```

### 2. 先装好底座 Skills，再开口提需求
社区上千个案例反复验证的第一铁律：**裸跑 Astra 做视频容易退化成平庸的淡入淡出幻灯片；装好底座 Skill 后，一次成片率质变。**

```bash
# 运行本仓库整理的一键安装脚本（核心底座：HyperFrames + Remotion + Shotcraft + Astra 101%）
bash scripts/install-video-skills.sh --core

# 若还需 Blender 3D / GSAP / Three.js / 纯代码音效（Earshot）等进阶能力：
bash scripts/install-video-skills.sh --all
```

### 3. 按你的目标视频类型选对管线

| 你想做的视频类型 | 首选技术管线 | 推荐挂载的 Skill / 工具 | 建议推理模式 |
|---|---|---|---|
| **SaaS 产品发布片 / 功能演示 / UI 动效** | `Remotion` 或 `HyperFrames` | `video-shotcraft` · `remotion-dev/skills` · `hyperframes` | 日常 `Medium` / 整片 `/persistent` |
| **口播科普 / 知识图解 / 数据可视化** | `Remotion` + 词级时间戳对齐 | `video-talkcraft` · `Math-To-Manim` · `earshot` | `Medium` 或 `High` |
| **仿做/像素级复刻爆款宣传片** | `HyperFrames` 逆向管线 | `heygen-com/hyperframes@reverse-any-video` | `High` 或 `/persistent` |
| **三维产品转台 / 建筑漫游 / 品牌短片** | Headless `Blender (bpy)` + `Three.js` | `astra-animation` · `mcp-for-blender` · `blender-skills` | `/persistent`（预留 1–6 小时预算） |
| **高难度人物动作 / 写实电影镜头** | `Remotion/Blender` 运动预演 → 生成模型 | Astra 出 Control MP4 → `Seedance 2.5` / `Veo 3.1` / `Kling` | `High` 写预演 + 交接 Prompt |
| **单文件零依赖炫技 3D / 着色器短片** | 单一 `index.html`（WebGL / Shader / WebAudio） | `threejs-skills` + `scripts/record-html-to-mp4.mjs` | `High` / `Extra High` |

### 4. 启动你的第一支闭环成片
尽量在**已有产品代码库**（而非空文件夹）中启动 `codex`，把 [`02-skills/codex-agents-template.md`](./02-skills/codex-agents-template.md) 的规则贴入项目的 `AGENTS.md`，再从 [`03-prompts/production-prompts.md`](./03-prompts/production-prompts.md) 挑选一条帧精确配方即可开拍。

---

## GPT-6.3 Astra 视频能力速览（2026-12 发布）

- **上下文与输出上限**：`1,050,000` tokens 输入上下文，单次最高 **`128,000` tokens 输出**（足以一次性完整写出数千行不截断的 Three.js / Blender Python / Remotion 工程）。
- **原生音视频理解（Native Video & Audio）**：API 支持 `video_read` 直接读取最高 512 MB 视频与多轨音频（最高 64 MiB/段、20 分钟录音），能识别画面运动轨迹、节拍卡点、语气变化与音画不同步；在 Codex CLI 中则可通过 `ffmpeg` 抽取时间戳关键帧配合 `view_image` 完成逐帧视觉回归检查。
- **Persistent Mode（持久模式 $\infty$）**：ChatGPT Pro `$200` 套餐的核心杀手锏。在桌面端点击推理滑块旁的 `∞` 按钮，或在 Codex CLI `0.178+` 单独输入 `/goal`（或 `/persistent`），即可让 Astra 围绕可验证目标自主渲染、看帧、修穿模、调灯光长达数小时至 24 小时。 Pro 套餐配额较 6.2 提升 **3 倍**，是重度程序化视频渲染的最佳试验场。

---

## 许可说明

本仓库整理的指南、工程模板与工具脚本采用 MIT 协议开源；所收录的社区第三方 Prompt 与开源项目版权均归原作者所有，并在对应条目中完整保留原作者署名与一手出处链接。
