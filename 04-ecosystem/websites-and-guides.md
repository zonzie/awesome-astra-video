# 必收藏网站、官方文档、视觉画廊与创作者雷达

---

## 一、OpenAI 官方 GPT-6.3 Astra & Codex 必读文档

| 站点 / 文档 | 链接 | 核心看点 |
|---|---|---|
| **GPT-6.3 Astra 官方发布页** | https://openai.com/index/introducing-gpt-6-3-astra/ | 官方 *“Made by Astra”* 自制发布片、原生音视频能力演示、基准对比与价格表 |
| **Codex & ChatGPT 6.3 新特性速查** | https://learn.chatgpt.com/docs/whats-new/gpt-63-astra | 如何在 ChatGPT 与 Codex 中切换 `gpt-6.3-astra`、上传音视频分析与开启持久模式 |
| **Codex Persistent Mode 官方指南** | https://learn.chatgpt.com/docs/long-running-work | 详解桌面端 `∞` 按钮与长时自主运行机制、休息态（Resting）零 Token 计费说明 |
| **GPT-6.3 迁移与提示词工程指南** | https://developers.openai.com/api/docs/guides/latest-model?model=gpt-6.3-astra | 从 6.2 升级注意事项、删减旧冗余规则建议，以及官方 Codex 系统提示词片段 |
| **API 模型规格页 (`gpt-6.3-astra`)** | https://developers.openai.com/api/docs/models/gpt-6.3-astra | `1,050,000` 上下文、`128,000` 最大输出、长上下文阶梯定价与速率限制 |
| **原生视频理解 (`video_read`) 指南** | https://developers.openai.com/api/docs/guides/tools-video-understanding | Files API 上传视频 + `video_read` 动态帧率抽检与音画联合审片调用示例 |
| **原生音频理解指南** | https://developers.openai.com/api/docs/guides/audio-understanding | Responses API 直传 20 分钟以内音频分析语音语调、BGM 节奏与环境音 |
| **Persistent Reasoning API 指南** | https://developers.openai.com/api/docs/guides/persistent-reasoning | 最高 24 小时后台持续推理、`clock` 托管工具配置及与固定 `effort` 互斥说明 |

---

## 二、在线创作画布、镜头画廊与 Skill 搜索平台

| 平台名称 | 网址 | 用途与亮点 |
|---|---|---|
| **Skills.sh（Agent Skills 注册表）** | https://skills.sh/ | 检索全网 Agent Skills 安装量排行榜（输入 `video`、`remotion`、`hyperframes`、`blender` 即可按热度筛选） |
| **SandBase Lab — GPT-6.3 Astra 视频馆** | https://www.sandbase.ai/lab/ai-videos/gpt-6-3-astra | 在线全屏播放 380+ 支社区真实 Astra 视频，点击 **Recreate** 可直接带原 Prompt 进入多模型同台竞技场 |
| **Flowith（云端 Codex + Blender 画布）** | https://flowith.io/ | 在同一张无限画布上串联 GPT-6.3 Astra Codex、云端 Mac Blender 渲染与 Seedance / Veo / 音频模型 |
| **HyperFrames 官网 & Studio** | https://hyperframes.heygen.com/quickstart · https://hyperframes.studio/ | HeyGen 开源 HTML→MP4 视频框架快速上手文档与可视化桌面端 Studio 下载 |
| **Remotion Agent Skills & Codex 插件文档** | https://www.remotion.dev/docs/agents/skills · https://www.remotion.dev/docs/agents/codex-plugin | Remotion 官方 AI 系统提示词、WebMCP Studio 几何检查协议与 Codex 插件指南 |
| **video-shotcraft 150 镜头在线画廊** | https://vincentwei1021.github.io/video-shotcraft/ | 可直接预览全部 124 张镜头配方卡 / 150 种动效效果，看中哪张直接在 Codex 点名卡号即可复用 |
| **video-talkcraft 口播动效预览画廊** | https://vincentwei1021.github.io/video-talkcraft/ | 浏览全部旁白驱动图解视频的运镜与视觉强调配方卡 |
| **630 种 C++ 3D 动画视觉风格馆** | https://cpp-3d-styles.petergostev.chatgpt.site/ | Peter Gostev 用 Astra 打造的 630 种三维光影材质风格在线检索墙，选好风格直接喂给 Codex |
| **Earshot 纯代码音效在线试听** | https://leonxlnx.github.io/earshot-site/ | 在线试听纯 CPU 代码生成的各类 UI、物理与转场音效 |
| **Astra 3D Studio 架构交互图** | https://0xcodez.github.io/astra-3d-studio/map/ | 多智能体分工做 3D 电影（物理调研 → Astra Persistent 建模打光 → 盲审修帧）的可视化蓝图 |
| **OpenMontage & OpenFilm** | https://openmontage.video/ · https://openfilm.dev/ | 两大热门开源 AI 视频 Agent 系统的在线演示与文档入口 |

---

## 三、一线工程师幕后拆解与高价值实战长文

1. **OpenAI DX 工程师揭秘如何指挥 Astra 自制官方发布片**（Dominik Kundel `@dkundel`）：
   - 推文串：https://x.com/dkundel/status/2131522632688291959
   - 核心方法论：**先写概念简报（Concept Brief）→ 建立可复用的 HyperFrames 动效组件库 → 在同一个 Codex 线程内多轮审片反馈闭环**。
2. **单条 Persistent Mode Prompt 跑 6 小时自建 GPU 渲染器产出 40 秒森林驾驶大片**（Dominik Kundel `@dkundel`）：
   - 原帖与完整 Prompt：https://x.com/dkundel/status/2131537806073684464
3. **两条 Prompt 打造照片级 Sutro Baths Blender 建筑短片**（Sharif Shameem `@sharifshameem`）：
   - 方法解析：https://x.com/sharifshameem/status/2131472455046930477 （第一条搭完整结构，第二条下令持续自我改进直至照片级写实）。
4. **Simon Willison 的 GPT-6.3 Astra 开发者速评**：
   - 博客：https://simonwillison.net/2026/Dec/11/gpt-63-astra/ （含 `video_read`、`persistent` 请求结构与五档推理强度实测对比）。
5. **How I AI：深度体验 GPT-6.3 Astra 72 小时与 12 小时 Persistent Mode 实战**（Claire Vo）：
   - 文章：https://www.lennysnewsletter.com/p/i-hated-gpt-62-gpt-63-astra-changed

---

## 四、X（Twitter）值得长期盯紧的视频 Agent 实战派账号

| 账号 | 代表方向 |
|---|---|
| [`@dkundel`](https://x.com/dkundel) | OpenAI DX 工程师，Codex + HyperFrames + Persistent Mode 6 小时长跑标杆案例源头 |
| [`@Kashiko_AIart`](https://x.com/Kashiko_AIart) | 最硬核的 Remotion + WebGL 三维物理运动预演（Control MP4）契约式长提示词作者 |
| [`@Naonekozamurai`](https://x.com/Naonekozamurai) | 「Astra 写 Remotion 几何运动预演 → Seedance 2.5 出二次元/电影大片」二段流实操先锋 |
| [`@petergostev`](https://x.com/petergostev) | 630 种 C++ 3D 视觉风格库与纯代码转视频探索者 |
| [`@d4m1n`](https://x.com/d4m1n) | 在真实业务代码库内调用 Remotion + 本地 TTS + FFmpeg 一次成片的标杆实践者 |
| [`@foma_on_x`](https://x.com/foma_on_x) | 「先录旁白测准时间节点 → 再用 Remotion 精准落帧」高留存图解视频工作流 |
| [`@paojiaofty`](https://x.com/paojiaofty) | 反淡入卡片风、专注刚体/软体物理质感与 4K60 代码直出动效 |
