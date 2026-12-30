# GPT-6.3 Astra + Codex 视频生态核心开源仓库总表

> 以下收录的全部 25+ 个 GitHub 仓库均已通过 GitHub API 实测核验存活与 Star 量级（截至 2026 年 12 月底），无任何失效或臆造链接。

---

## 一、GPT-6.3 Astra 专属作品库、Prompt 库与调优套件

| 仓库 | Stars 参考 | 定位与核心价值 |
|---|---|---|
| **[`51bodila/101-percent-of-astra-6.3`](https://github.com/51bodila/101-percent-of-astra-6.3)** | ★ 1.6K+ | 按 OpenAI 官方文档与工程师推荐配置打磨的 **16 个 Codex 技能 + `codex -p astra` Profile + 10 条精简 `AGENTS.md` 铁律**（含 `$astra-motion` 与 `$astra-persistent-mode`）。 |
| **[`flowith-ai/awesome-gpt-6.3-astra`](https://github.com/flowith-ai/awesome-gpt-6.3-astra)** | ★ 1.1K+ | 全网最全的 GPT-6.3 Astra 实战作品索引：收录 X 上 **2,900+ 真实作品**（带封面、MP4 直链、作者制作说明、按技术栈分类、25 篇深度复现 Recipe、46 项生态资源及内置 Agent 检索 Skill）。 |
| **[`systoai-design/astra-animation`](https://github.com/systoai-design/astra-animation)** | ★ 300+ | 免费开源的电影级 3D 产品短片导演 Skill（曾指导制作 Pragma 97.5 秒品牌短片），含完整运镜法则与 `motion_check.py` / `check_film.py` 质检工具。 |
| **[`0xCodez/astra-3d-studio`](https://github.com/0xCodez/astra-3d-studio)** | ★ 295+ | 面向 **GPT-6.3 Astra Persistent** 的多引擎三维制片工坊：确定性 Three.js（支持 `?t=<sec>` 与 `?pass=final\|clay\|wire`）、无头 Blender `bpy` 适配器与 Unreal Engine 5 Python 桥接。 |
| **[`LuxRealGrowth/awesome-astra-video-prompts`](https://github.com/LuxRealGrowth/awesome-astra-video-prompts)** | ★ 25+ | 专门收集 Astra + 编程智能体做视频的 **24 条逐字原版生产 Prompt**（支持中文等 6 语种 README、带 WebP 动图预览与社区经验总结）。 |
| **[`sandbase-lab/awesome-gpt-6-3-astra`](https://github.com/sandbase-lab/awesome-gpt-6-3-astra)** | 每日同步 | 收录 386 支分类精选 Astra 视频与 43 条原版 Prompt，附极高质量的 **7 模式视频提示词指南**、**API→HTML→MP4 教程**与 Playwright 无头录制脚本 `scripts/record.mjs`。 |

---

## 二、Agent 原生视频制作框架与旗舰工作台

| 仓库 | Stars 参考 | 定位与核心价值 |
|---|---|---|
| **[`openai/codex`](https://github.com/openai/codex)** | ★ 140K+ | OpenAI 官方开源终端编码智能体。`v0.177.3+` 默认搭载 GPT-6.3 Astra，`v0.178.0+` 支持 `/goal`、`/persistent` 持久模式与 `/plugins`。 |
| **[`heygen-com/hyperframes`](https://github.com/heygen-com/hyperframes)** | ★ 116K+ | HeyGen 开源的爆款 Agent 视频编辑器：写原生 HTML/CSS/GSAP 渲染确定性 MP4，支持 Codex / Claude Code 及桌面端 Studio，内置 `/reverse-any-video` 等王牌技能。 |
| **[`OpenMontageInc/OpenMontage`](https://github.com/OpenMontageInc/OpenMontage)** | ★ 91.9K+ | 开源 AI Agent 全流程视频生产系统：将自然语言需求转化为从剧本、动画、配音、剪辑到最终渲染的完整成片。 |
| **[`Vincentwei1021/video-shotcraft`](https://github.com/Vincentwei1021/video-shotcraft)** | ★ 29.8K+ | Codex / Claude Code 电影感产品宣传片顶流 Skill：124 张镜头配方卡、150 个动效预览、自动截真实网页、鼓点同步、浏览器精修工作台及**剪映专业版草稿导出**。 |
| **[`krillinai/OpenCreator`](https://github.com/krillinai/OpenCreator)** | ★ 15.2K+ | 原 KrillinAI，由 Codex 驱动的开源创作者 AI 工作空间：集视频下载、120+ 语种翻译配音、Agent 自动化生图/生视频/混剪于一体，适合出海社媒矩阵。 |
| **[`openfilm/openfilm`](https://github.com/openfilm/openfilm)** | ★ 12.2K+ | 开源 AI 视频 Agent 平台：把任意编程智能体变成视频制作智能体，并提供可视化编辑器随时微调 Agent 生成的每一层元素。 |
| **[`remotion-dev/skills`](https://github.com/remotion-dev/skills)** & **[`codex-plugin`](https://github.com/remotion-dev/codex-plugin)** | ★ 10.6K+ | Remotion 官方维护的 Agent Skills 集合与官方 OpenAI Codex 插件，React 代码视频生态基石。 |
| **[`Vincentwei1021/video-talkcraft`](https://github.com/Vincentwei1021/video-talkcraft)** | ★ 3K+ | 专攻口播与旁白驱动解说视频的 Codex Skill：词级语音同步、109 张动态视觉配方卡与反幻灯片运镜系统。 |
| **[`simplexlabs/montage`](https://github.com/simplexlabs/montage)** | ★ 28+ | 专为编码智能体定制的 Remotion 发布片脚手架，其 `AGENTS.md` 中的去 AI 味视觉规则被社区广泛传抄。 |
| **[`leodavincs/kurgu`](https://github.com/leodavincs/kurgu)** | ★ 16+ | 面向 Codex / Claude Code 代码视频的本地开源 Premiere 风格时间线审阅与导演编辑器。 |

---

## 三、3D 渲染、数学动画、风格配方与音效工具链

| 仓库 | Stars 参考 | 定位与核心价值 |
|---|---|---|
| **[`emilkowalski/skills`](https://github.com/emilkowalski/skills)** | ★ 69.2K+ | 设计工程大师 Emil Kowalski 的动效审美、编舞与性能审查技能库。 |
| **[`ahujasid/mcp-for-blender`](https://github.com/ahujasid/mcp-for-blender)** | ★ 42.5K+ | Blender 3D 社区标准 MCP 插件，让大模型实时双向操控 Blender 建模、材质与打光。 |
| **[`greensock/gsap-skills`](https://github.com/greensock/gsap-skills)** | ★ 20.6K+ | GreenSock 官方出品的 GSAP 时间轴与插件最佳实践 Agent Skills。 |
| **[`EL4CTEO/blender-skills`](https://github.com/EL4CTEO/blender-skills)** | ★ 8.3K+ | 支持 Codex 的 Blender 5.3 专业级全工序 Agent Skills（建模/UV/PBR/骨骼/几何节点/渲染 QA）。 |
| **[`Leonxlnx/earshot`](https://github.com/Leonxlnx/earshot)** | ★ 8.1K+ | 零音频模型依赖、纯 CPU 代码为编程智能体实时合成物理与 UI 音效（SFX）。 |
| **[`CloudAI-X/threejs-skills`](https://github.com/CloudAI-X/threejs-skills)** | ★ 5.8K+ | Three.js 场景搭建与三维动画专项 Agent Skills。 |
| **[`HarleyCoops/Math-To-Manim`](https://github.com/HarleyCoops/Math-To-Manim)** | ★ 3.5K+ | 3Blue1Brown 风格的数学与物理硬核科普动画管线，提供专门适配 **GPT-6.3 Astra** 的概念规划与渲染自检包。 |
| **[`petergpt/cpp-3d-styles`](https://github.com/petergpt/cpp-3d-styles)** | ★ 3.3K+ | **630 种 C++ 3D 动画视觉风格库**：每种风格均附 6 秒样片、视觉配方与完整 C++ 渲染代码及 `Code to Video` Skill。 |
| **[`digitalsamba/agent-video-toolkit`](https://github.com/digitalsamba/agent-video-toolkit)** | ★ 3.2K+ | 极低成本的 Agent 视频生产工具包（剧本、开源配音、FFmpeg 合成与渲染）。 |

---

## 四、值得直接 Clone 下来拆源码学习的 GPT-6.3 Astra 真机成片工程

1. **[`w1379/Edinburgh-Through-the-Lens`](https://github.com/w1379/Edinburgh-Through-the-Lens)**（★ 334+）：用 **GPT-6.3 Astra + Codex + Blender + Python + LiDAR 高程数据** 重建雨后爱丁堡老城（含 44 秒成片、14 幅静帧与完整可编辑源码）。
2. **[`Chaotic-Pendulum/Gensokyo-3D`](https://github.com/Chaotic-Pendulum/Gensokyo-3D)**（★ 124+）：由 GPT-6.3 Astra 编写代码程序化生成的 33 处三维区域、**35 个 Blender 工程与 4K 短片**，学习大规模 3D 场景分块与自动导出的绝佳样本。
3. **[`flowith-ai/OpenShanshui`](https://github.com/flowith-ai/OpenShanshui)**（★ 41+）：由 GPT-6.3 Astra 在 Codex 中协助构建的中国水墨山水 3D Blender Python 套件（570 座水墨山峰、10 公里 Cycles 飞行漫游，零视频生成大模型）。
4. **[`Tejashmakwana/astra-atomik-launch-video`](https://github.com/Tejashmakwana/astra-atomik-launch-video)**：完全开源可本地复现的 Astra + Remotion SaaS 发布片工程（包含本地素材、渲染脚本、验证步骤与最终 MP4）。
