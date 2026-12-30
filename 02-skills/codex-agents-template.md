# 视频项目专用 `AGENTS.md` 模板（可直接复制到你的视频工程根目录）

把下方内容保存为你视频工程目录（或产品仓库 `video/` 子目录）下的 `AGENTS.md`。Codex 每次会话都会自动读取这些短规则，从根源上杜绝「一次盲写全片」「随机闪烁」「廉价 PPT 感」和「未验帧就交差」。

---

```markdown
# Video Production Rules (GPT-6.3 Astra + Codex)

## 1. Workflow & Scope
- 先装/用对 Skill：做 React 视频优先启用 Remotion / `video-shotcraft` / `video-talkcraft`；做 HTML/GSAP 视频启用 `hyperframes`；做 3D 短片启用 `astra-animation` 或 Blender `bpy`。
- 严禁未经分镜与静帧验证就一次性盲写整支长视频。按「分镜 JSON → 单镜头峰值静帧 → 注入运动 → 抽帧自检 → 下一镜头 → 混音总成」推进。
- 若在已有产品仓库内制作宣传片：必须直接复用仓库真实 Design Tokens（配色/字体/圆角）、Logo SVG 与真实页面截图，严禁手绘虚假的示意 UI。
- 未经明确指示，不得修改或删除视频输出目录以外的业务源码。

## 2. Determinism & Anti-Slop Motion Rules
- 单一绝对时钟：所有位移、透明度、相机轨道与字幕必须为当前帧号 `frame`（或确定性时间戳 `t`）的纯函数。
- 100% 可复现帧：严禁在渲染路径中使用无种子的 `Math.random()`、`Date.now()`、异步网络请求或无限循环动画（`repeat: -1`）；严禁两条时间轴同时修改同一属性。
- 拒绝平面图片拉伸冒充动画；拒绝纯单色死板背景（叠加克制的暗角、层次光感或细微纹理）；所有文字保留 ≥8% 画幅安全边距。
- 镜头衔接优先做「动作/视线/元素位置交接（Handoff）」，运动过程果断，落定后预留充足阅读静止期。
- 有旁白或 BGM 时：必须先测定音频时长、词级时间戳或鼓点 BPM 网格，再让视觉关键帧去贴合声音节点。

## 3. Mandatory Render Verification (Done Criteria)
在宣布任何视频任务完成前，必须依次完成以下检查并贴出证据：
1. 抽取每个镜头入场、峰值、落定三处关键帧 PNG，使用 `view_image` 目视检查：确认无文字截断、无重叠穿模、无空白黑帧、控制台 `0` 报错。
2. 对最终输出的 MP4 执行 `ffprobe` 与完整解码校验（确认分辨率、帧率、总帧数 `duration * fps`、音轨流状态完全符合需求规格，且 `ffmpeg -v error -i <mp4> -f null -` 零错误）。
3. 交付清单：最终 MP4 路径 + 可编辑源码 + 分镜时间轴配置 + 一键重渲染命令。
```
