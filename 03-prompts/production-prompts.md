# 10 套社区真实验证的原版高分视频 Prompts

以下配方精选自 OpenAI 工程师公开实录、[`LuxRealGrowth/awesome-astra-video-prompts`](https://github.com/LuxRealGrowth/awesome-astra-video-prompts) 与 [`sandbase-lab/awesome-gpt-6-3-astra`](https://github.com/sandbase-lab/awesome-gpt-6-3-astra)，保留关键原版措辞并标注适用管线与出处。

---

## 1. 单文件零依赖 1080p60 自包含短片通用母版
- **来源**：SandBase Lab 386 支视频提炼标准母版
- **工具栈**：GPT-6.3 Astra（API / ChatGPT / Codex）→ 单一 `astra.html` → `scripts/record-html-to-mp4.mjs`

```text
Build [你的主题，例如：一座雨夜霓虹赛博朋克跨海大桥的车流与无人机穿梭] as ONE self-contained HTML file that plays from disk with no build step.

Length: 15 seconds at 60 fps, 1080p (900 frames). Hold cleanly on the final frame.
Look: [风格，如 photorealistic cinematic / stylized ink], [情绪氛围]. Light comes from [光源方向，如 low sunset from the left with volumetric fog].
Camera: [一条连续运镜轨迹，如 low-altitude drone dolly forward through the bridge cables, banking right to reveal the skyline, then settling on the hero tower].
Sound: Procedural ambient bed + sound effects synthesized in WebAudio API timed to the camera whooshes (or: silent).
Rules: [硬性物理/数量约束，如 exact 3-act pacing: 0-5s approach, 5-11s cable fly-through, 11-15s skyline reveal & title hold].

Technical:
- Everything inline: no external fonts, images, 3D models or audio files. Procedural textures, geometry and sound in code.
- Deterministic clock driven by a single elapsed-time variable so headless capture is 100% repeatable.
- Fill the viewport, no scrollbars, smooth 60 fps.
- Before finishing, verify the page loads with zero console errors and runs to 15.0s cleanly.
```

---

## 2. 已有代码库内「一次成片」产品宣传片（AdCar TV 模式）
- **原作者**：Dan (`@d4m1n`) · **工具栈**：Codex + GPT-6.3 Astra + Remotion + FFmpeg + 本地 TTS
- **精髓**：直接在你自己的产品 Git 仓库里运行，让 Astra 把项目现成的 3D 组件、UI 页面、图标和音效直接拉进 Remotion！

```text
Can we create an overall launch video presenting our product in this repository?

Make an intro promo video of 30-45s showing sharp visuals — pull our actual UI components / real screenshots, brand colors, logos, and any 3D or audio assets already in the codebase directly into a Remotion project.
Come up with a structured artboard and shot list (JSON) first, verify static peak frames for each scene, use TTS for voiceover and ffmpeg/Remotion to sync voice + BGM + sound effects, and render the final 1920x1080 30fps MP4.
```

---

## 3. 帧精确 SaaS 更新日志契约（`FeatureReveal`）
- **原作者**：OpenReplay Team · **工具栈**：Codex + `remotion-dev/skills`
- **精髓**：最短但最稳的 Remotion 起步契约——**把所有动画写成帧区间算术，彻底消灭随机猜测**。

```text
Create a Remotion composition called FeatureReveal.

- 15 seconds at 30fps (450 frames), 1920x1080.
- Dark background (#0d1117) with subtle radial vignette and fine grain.
- A headline "Ship changelogs as video" fades and rises 24px over frames 0-30, holds, then fades out over frames 420-450.
- Three feature rows below the headline, each sliding up from 40px with a damped spring, staggered: row 1 enters at frame 60, row 2 at 90, row 3 at 120.
- Register FeatureReveal in Root.tsx with exact durationInFrames=450 and fps=30.
- Render key stills at frames 25, 105, 240, and 435 to inspect layout before rendering out/feature-reveal.mp4.
```

---

## 4. `video-shotcraft` 电影感网页宣传片（支持导出剪映草稿）
- **原作者**：`Vincentwei1021` · **前置**：`npx skills add Vincentwei1021/video-shotcraft -g -y`

```text
用 video-shotcraft 给当前项目的网页产品做一支 36 秒电影感发布宣传片：
1. 启动本地页面并截取真实高清界面截图（严禁手绘假 UI），严格映射产品的真实配色与字体 Token；
2. 从镜头配方库中挑选 6-8 张高反差运镜卡（包含 spotlight-hero-card 特写、2.5D 空间推拉与 deck-deal-flyin 组合展示）；
3. 先生成节拍表与镜头清单，配齐鼓点同步剪辑（beat-sync）与转场音效；
4. 逐帧完成 QA 检查后输出 1080p MP4，并额外导出一份剪映专业版（JianYing Pro）可编辑草稿包。
```

---

## 5. 口播优先、词级对齐的知识图解视频（Foma & `video-talkcraft` 模式）
- **来源**：`@foma_on_x` & `video-talkcraft` 实战工作流
- **精髓**：**先有配音文件与实测词级时间戳，再写画面代码**；确保念到核心词时画面已经落稳。

```text
读取 audio/narration.mp3（或先按 script.md 生成配音并提取词级/句级精确时间戳 JSON）。
使用 Remotion（配合 video-talkcraft 规范）构建一支 1920x1080 30fps 的图解视频：
- 严格围绕实测的旁白时间节点编排构图切换，绝不采用空洞的列表幻灯片；
- 当旁白念出关键结论或数据时，压缩入场动画时长，确保声音落点那一帧对应图形/标签恰好在画面到位；
- 在观众阅读核心标签期间停止多余相机晃动，保持重点细节清晰可读；
- 叠加上时间轴精确同步的字幕轨，渲染 MP4 并用 ffprobe 验证音画总时长一致。
```

---

## 6. Blender 3D 产品转台（首中尾静帧预检法）
- **原作者**：Kingy.ai · **工具栈**：Codex + Headless Blender (`bpy` / `mcp-for-blender`)
- **精髓**：「先渲第 1、96、192 三张静帧再渲全序列」是发现机位跑偏最省时间的杀手锏。

```text
Make an eight-second 3D product turntable animation in headless Blender (Python bpy) at 1920 × 1080, 24 fps, frames 1–192.
- Move the camera along a smooth arc from a right-front elevated view to a left-front view, with smooth bezier easing at the beginning and end.
- Keep the product stationary at world origin, preserve exact enclosure dimensions, keep the accent indicator light visible, and set up deliberate three-point studio area lighting with subtle floor reflection.
- IMPORTANT: Render ONLY frames 1, 96, and 192 first and inspect them with view_image to verify framing, exposure, and zero clipping before rendering the full 1–192 sequence.
- Save animation_v001.blend and compile the rendered PNG sequence into out/turntable.mp4 via ffmpeg.
```

---

## 7. 高难度 3D 运动预演（Remotion Control MP4 严苛物理契约）
- **原作者**：かし子 (`@Kashiko_AIart`，日推现象级长提示词中文精译实战版)
- **用途**：生成物理与机位 100% 受控的 15 秒几何替身动作片，直接作为下游 Seedance / Veo 的运动控制源。

```text
请用 TypeScript + Remotion + WebGL (Three.js) 制作一支 15 秒、横屏 16:9、30fps（共 450 帧）、无声、零外部素材的三维高速跑酷运动预演（Motion Previz）视频。

【角色与场景】
- 使用极简高辨识度几何体：人物由「球体头部 + 胶囊体躯干」构成（通过身体前倾角、起跳前压缩蓄力、落地缓冲下沉来传达真实重量与高速感）；环境包含高低平台、横杆与斜坡。
- 全片所有位置与相机参数必须是 useCurrentFrame() 的确定性函数，同一帧号永远输出同一姿态。

【连续动作与运镜硬约束】
- 在 15 秒内一气呵成完成：助跑起跳 → 跨跃间隙 → 翻越障碍 → 落地翻滚缓冲并立刻再加速冲向镜头。
- 相机必须用连续平滑轨道串联「背侧跟拍 → 斜后方 → 侧面掠过 → 弧线绕至正前方迎面迫近」。
- 铁律：当机位从背后转到正面时，必须沿人物外围画圆弧绕行，严禁两点直线插值导致相机穿透人物模型！每个落脚点下方必须有真实支撑面，严禁悬空踏步、穿地或与障碍物穿模。

【验证与交付五件套】
渲染前先对所有帧做数值扫描（确认无穿地、无碰撞穿透、无 NaN/跳变）；渲染 MP4 后用 ffprobe 核验时长/分辨率/帧数，并用 ffmpeg 完整解码自检，抽取每次腾空、落地与机位切换的代表帧用 view_image 目视复核。
交付：1) 预演 MP4；2) 可编辑 Remotion/TS 源码；3) 记录各动作起止帧与机位的 shots.json；4) 重渲染命令；5) 自检报告。
```

---

## 8. Remotion 运动预演 → Seedance 2.5 / 生成模型交接指令
- **原作者**：なお (`@Naonekozamurai`)
- **精髓**：把上一条 Astra 渲染出的几何预演 MP4 喂给生成式视频模型时，附上这段话，既能锁死完美运镜，又能放开手脚修掉几何小人的僵硬感！

```text
（日文原版）
Remotionで作成した動画はあくまで動きを参照するだけの動画。
参照動画で不自然な挙動や不自然な女の子の体勢は、動画化の際にどんどん修正して良い。
動画では、前後のつながり、動画としてのかっこよさを重視してほしい。

（中文直出可用版）
这段由 Remotion 渲染的视频仅作为镜头轨迹与主体运动节奏的参考（Motion Reference）。
参考视频中几何替身任何僵硬或不自然的肢体姿态，在生成正式画面时请大胆修正为自然流畅的真实人体动作与衣摆物理惯性。
请重点保证前后镜头的空间连贯性、光影一致性以及成片的电影级帅气度。
```

---

## 9. HyperFrames 爆款视频逆向复刻（`/reverse-any-video`）
- **来源**：`@Miguel07Code` & HeyGen HyperFrames 官方技能
- **前置**：已安装 `heygen-com/hyperframes` Skills，且你拥有目标参考视频的使用权。

```text
$reverse-any-video
分析 reference/launch-ref.mp4 的镜头切分、排版层级、配色体系、缓动节奏与转场设计（先用 ffmpeg 按场景切换抽帧并提取音频节拍时间点）。
在当前 HyperFrames 工程中，用纯 HTML + CSS + GSAP 将其重构为一套 100% 可编辑的代码模板，并把其中的品牌名称、Logo 与产品截图替换成 assets/ 目录下的我们自己的产品素材，逐帧比对还原度后输出 1080p60 MP4。
```

---

## 10. 导演级元提示词（让 Astra 先写分镜 + 负面清单 + 兜底预案）
- **原作者**：The AI Average · **用途**：当你只有一个模糊想法时，先用它生成可直接投产的分镜规格书。

```text
Act as a film director, animation supervisor, and technical motion engineer.
Develop a complete production specification for a [30]-second animated video.

Story / Product Brief:
[一句话描述你要传达的产品价值或故事]

Define concretely:
1. Visual style, color palette (HEX), lighting direction, and typography rules
2. Frame-accurate shot-by-shot breakdown (frame ranges at 30fps, focal subject, camera trajectory, visual handoff to next shot, audio cue)
3. The exact build prompt I should hand to Codex (Remotion / HyperFrames / Blender)
4. Hard negative constraints (anti-slop & physics failure modes to forbid)
5. Three concrete fallback adjustments if the first render feels choppy or overcrowded
```
