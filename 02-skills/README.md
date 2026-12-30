# GPT-6.3 Astra + Codex 必装视频 Agent Skills 与 MCP 清单

> **为什么必须先装 Skill？**
> 自 Codex `0.176.0+` 起，Agent 通过扫描 `~/.agents/skills/`、`~/.codex/skills/` 或项目内 `.agents/skills/` 按名称精准按需挂载专业知识库。没有 Skill 时，Astra 只能凭通用记忆手写简陋动画；装上头部 Skill 后，它会直接按工业级帧时间轴、镜头配方卡、物理弹簧参数与自检脚本工作。

使用通用 Skills CLI（`npx skills add <owner/repo>`）或本仓库 [`scripts/install-video-skills.sh`](../scripts/install-video-skills.sh) 即可一键安装。

---

## 一、T0 核心必装底座（装好这 5 套即可覆盖 85% 场景）

| 排名 / Skill 源 | 量级参考 | 核心能力与杀手锏 | 安装命令 & Codex 调用方式 |
|---|---|---|---|
| **1. HyperFrames 全家桶**<br>[`heygen-com/hyperframes`](https://github.com/heygen-com/hyperframes) | ★ 116K+<br>2.1M+ installs | HeyGen 开源的 Agent 原生视频框架：写 HTML/CSS/GSAP/Three.js 直出确定性 MP4。包含 `hyperframes`、`reverse-any-video`（**逆向复刻任意参考视频为代码**）、`product-launch-video`、`pr-to-video`、`music-to-video`、`faceless-explainer` 等十余个子技能。 | `npx -y skills add heygen-com/hyperframes -g -y`<br>调用：`$product-launch-video` / `$reverse-any-video` |
| **2. Remotion 官方 Skills**<br>[`remotion-dev/skills`](https://github.com/remotion-dev/skills)<br>+ [`codex-plugin`](https://github.com/remotion-dev/codex-plugin) | ★ 10.6K+<br>1.2M+ installs | React 程序化视频事实标准底座。包含 `remotion-best-practices`、`remotion-create`、`remotion-render`、`remotion-captions`（字幕）、`remotion-markup`、`remotion-maps`（地图运镜）、`remotion-studio`。 | `npx -y skills add remotion-dev/skills -g -y`<br>或在 Codex 输入 `/plugins` 安装官方 Remotion 插件 |
| **3. video-shotcraft**<br>[`Vincentwei1021/video-shotcraft`](https://github.com/Vincentwei1021/video-shotcraft) | ★ 29.8K+<br>19K+ installs | **产品宣传片神器**：内置 124 张精调镜头配方卡、150 个动效预览、自动抓取真实网页截图（禁画假 UI）、音乐鼓点卡点、音效编排、浏览器 Motion Workbench 二次编辑，且支持**一键导出剪映专业版（JianYing Pro）多轨可编辑草稿**。 | `npx -y skills add Vincentwei1021/video-shotcraft -g -y`<br>调用：`用 video-shotcraft 给当前项目做一支 35 秒宣传片` |
| **4. video-talkcraft**<br>[`Vincentwei1021/video-talkcraft`](https://github.com/Vincentwei1021/video-talkcraft) | ★ 3K+ | `video-shotcraft` 的姊妹篇，专攻**配音驱动的口播解说/科普图解视频**：词级（Word-level）配音对齐、109 张口播动态视觉配方卡、反 PPT 幻灯片的连续镜头系统。 | `npx -y skills add Vincentwei1021/video-talkcraft -g -y`<br>调用：`用 video-talkcraft 把这段口播稿和录音做成图解视频` |
| **5. 101% of Astra 6.3**<br>[`51bodila/101-percent-of-astra-6.3`](https://github.com/51bodila/101-percent-of-astra-6.3) | ★ 1.6K+ | 严格按 OpenAI 官方 Astra 文档与工程师实践打磨的 16 个 Codex 专属技能 + Profile：其中 **`$astra-motion`**（先静帧后动画 + 抽帧比对）、**`$astra-persistent-mode`**（持久模式任务书与防跑偏护栏）、**`$astra-task-brief`** 与 **`$astra-verify-done`** 做视频极其实用。 | `git clone https://github.com/51bodila/101-percent-of-astra-6.3 /tmp/astra101 && bash /tmp/astra101/install.sh` |

---

## 二、3D 建模、电影导演与物理相机 Skills & MCP

| Skill / MCP 仓库 | 量级参考 | 核心能力与适用场景 | 安装方式 |
|---|---|---|---|
| **astra-animation**<br>[`systoai-design/astra-animation`](https://github.com/systoai-design/astra-animation) | ★ 300+ | 专为 Astra 6.3 打造的**电影级 3D 产品短片导演 Skill**（Pragma 97.5s 品牌片同款）。强约束「单一视觉焦点、动作交接而非硬切、全局唯一时钟、音乐先行」，自带 `motion_check.py` 与 `check_film.py` 帧级质检脚本。 | `git clone https://github.com/systoai-design/astra-animation ~/.agents/skills/astra-animation` |
| **MCP for Blender**<br>[`ahujasid/mcp-for-blender`](https://github.com/ahujasid/mcp-for-blender) | ★ 42.5K+ | 最主流的 Blender MCP 桥接器：让 Codex 直接通过双向 Socket 操控本地打开的 Blender 实例，实时建网格、调材质、摆机位、拉取视口截图自检并整合 Poly Haven / Sketchfab 资产。 | 在 Blender 安装插件并在 `~/.codex/config.toml` 配置 `uvx blender-mcp` |
| **Blender 5.3 专业工作流 Skills**<br>[`EL4CTEO/blender-skills`](https://github.com/EL4CTEO/blender-skills) | ★ 8.3K+ | 面向 Codex / Claude Code 的模块化 Blender 5.3 技能集：涵盖硬表面建模、UV 展开、PBR 程序化材质、几何节点（Geometry Nodes）、角色绑定、灯光 Lookdev、导出管线与资产 QA。 | `npx -y skills add el4cteo/blender-skills -g -y` |
| **cc-blender-skill**<br>[`RobLe3/cc-blender-skill`](https://github.com/RobLe3/cc-blender-skill) | ★ 280+<br>8.7K+ installs | 10 个可链式加载的 Blender 技能（`blender-modeling`、`blender-lighting`、`blender-cameras`、`blender-animation`、`blender-rendering` 等），支持自然语言驱动复杂三维场景。 | `npx -y skills add roble3/cc-blender-skill -g -y` |
| **Three.js 动画技能集**<br>[`CloudAI-X/threejs-skills`](https://github.com/CloudAI-X/threejs-skills) | ★ 5.8K+<br>57K+ installs | 包含 `threejs-fundamentals` 与 `threejs-animation`，显著降低 Astra 手写单页 WebGL / Three.js 骨骼、相机轨道与后处理特效时的 API 幻觉。 | `npx -y skills add cloudai-x/threejs-skills -g -y` |

---

## 三、动效质感、时间轴编排与审美打磨 Skills

| Skill 仓库 | 量级参考 | 核心能力与适用场景 | 安装命令 |
|---|---|---|---|
| **GSAP 官方 AI Skills**<br>[`greensock/gsap-skills`](https://github.com/greensock/gsap-skills) | ★ 20.6K+<br>130K+ installs | GreenSock 官方出品：`gsap-core`、`gsap-timeline`、`gsap-react`、`gsap-performance`、`gsap-plugins`。配合 HyperFrames 或单页 HTML 写复杂交错时间轴必装。 | `npx -y skills add greensock/gsap-skills -g -y` |
| **Emil Kowalski 动效工程集**<br>[`emilkowalski/skills`](https://github.com/emilkowalski/skills) | ★ 69.2K+<br>405K+ installs | 顶级动效工程师 Emil 的品味编码：`animation-vocabulary`、`choreograph`（编舞级节奏）、`review-animations`、`improve-animations`、`animation-performance`。适合在成片前让 Astra 对动效曲线做审美复盘。 | `npx -y skills add emilkowalski/skills -g -y` |
| **iart-ai 动态设计技能包**<br>[`iart-ai/motion-design-skills`](https://github.com/iart-ai/motion-design-skills) | ★ 400+<br>13K+ installs | 涵盖 `motion-art-direction`（动态美术指导）、`beat-sync-editing`（音乐鼓点同步剪辑）、`animation-principles`（经典动画十二法则）与 `remotion-video`。 | `npx -y skills add iart-ai/motion-design-skills -g -y` |
| **C++ 630 种 3D 风格与转视频 Skill**<br>[`petergpt/cpp-3d-styles`](https://github.com/petergpt/cpp-3d-styles) | ★ 3.3K+ | 收录 630 种程序化 3D 视觉风格配方与 C++ 渲染源码，仓库自带 `Code to Video` Agent Skill，可直接指定风格编号让 Astra 迁移到你的短片。 | 克隆仓库或按其 README 挂载内置 Skill |

---

## 四、纯代码音效、FFmpeg 后期与多模态剪辑 Skills

| Skill 仓库 | 量级参考 | 核心能力与适用场景 | 安装命令 |
|---|---|---|---|
| **Earshot（纯代码合成音效）**<br>[`Leonxlnx/earshot`](https://github.com/Leonxlnx/earshot) | ★ 8.1K+<br>18K+ installs | **无需任何音频大模型 API、纯 CPU 代码实时合成高质感 UI/转场/物理碰撞音效（SFX）**！包含 `earshot` 与 `real-sound`，和 Remotion / HyperFrames 天生绝配。 | `npx -y skills add leonxlnx/earshot -g -y` |
| **Agent Video Toolkit (FFmpeg)**<br>[`digitalsamba/agent-video-toolkit`](https://github.com/digitalsamba/agent-video-toolkit) | ★ 3.2K+<br>24.8K+ installs | 面向编码 Agent 的全流程音视频工具箱：内置高可靠 `ffmpeg` 滤镜链、多轨混音、配音对齐与低成本渲染脚手架。 | `npx -y skills add digitalsamba/agent-video-toolkit -g -y` |
| **Higgsfield Video Explainer**<br>[`higgsfield-ai/skills`](https://github.com/higgsfield-ai/skills) | ★ 2.3K+<br>225K+ installs | `higgsfield-video-explainer`：高安装量的解说视频分镜规划与混合生成编排技能。 | `npx -y skills add higgsfield-ai/skills -g -y` |
| **Awesome GPT-6.3 Astra 案例检索 Skill**<br>[`flowith-ai/awesome-gpt-6.3-astra`](https://github.com/flowith-ai/awesome-gpt-6.3-astra) | ★ 1.1K+ | 仓库 `skills/gpt-6-3-astra-cases` 内置了可检索 2,900+ 真实 GPT-6.3 Astra 案例与 25 篇复现配方的检索 Skill，方便让 Agent 先查同类高赞实现方案再动手。 | `git clone` 后将 `skills/gpt-6-3-astra-cases` 软链至 `~/.agents/skills/` |
