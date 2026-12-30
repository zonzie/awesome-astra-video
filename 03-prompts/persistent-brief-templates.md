# Codex `$200` Pro 专属：Persistent Mode（持久模式）长跑任务书模板

> **启动姿势回顾**：
> - **Codex CLI (`v0.178.0+`)**：先单独输入 `/goal` 并按回车（或用 `/persistent` 开启持久模式），**然后再粘贴下方填好的任务书**。
> - **ChatGPT 桌面端**：选择 `GPT-6.3 Astra`，点击推理滑块右侧的 **`∞`（Infinity）按钮**，发送下方任务书。
> - **核心铁律**：Persistent Mode 必须绑定一个**可执行、会报错的 `Verify` 命令**（例如本仓库提供的 `scripts/verify-video.sh`），这样 Astra 才能在未来 1–8 小时内不断「修改 → 渲染 → 审帧 → 自我推翻重做」直至达标。

---

## 模板 A：端到端产品发布片（2–4 小时自主精修）

```markdown
Goal:
在当前仓库的 `video-promo/` 子目录中，端到端构建并渲染出一支 45 秒、1920x1080、60fps（2700 帧）的旗舰产品发布短片 `out/launch-final.mp4`，配备鼓点同步的合成音效/BGM 与可复现源码。

Context:
- 产品真实代码与品牌配色位于当前仓库（优先读取现有 CSS 变量/Tailwind 配置、Logo SVG 与真实运行界面截图）。
- 已安装的全局 Skills（优先按需调用）：`video-shotcraft`、`remotion-best-practices`、`astra-motion`、`earshot`。

Constraints:
- 严禁修改 `video-promo/` 以外的任何业务代码或配置文件；严禁执行破坏性 Git 命令。
- 所有画面必须 100% 确定性渲染（禁用无种子 `Math.random()` / `Date.now()`），严禁手绘假 UI 代替真实产品界面。
- 本地预览服务仅绑定 `127.0.0.1`，任务结束前清理自己启动的后台进程。

Done when:
1. 包含至少 7 个有明确视觉交接（Handoff）的镜头：痛点引入 → 核心界面亮相 → 3 个杀手级交互特写 → 性能/数据对比动效 → 品牌收尾定格。
2. 每个镜头的首帧、峰值帧、落定帧均已导出 PNG 并通过 `view_image` 逐张核验：无文字溢出、无低对比度撞色、无空白跳帧。
3. 音轨采用代码合成音效或项目内置音频，重拍切换与音乐节拍误差 ≤ 2 帧。
4. `out/launch-final.mp4` 通过 `ffprobe` 参数校验与 `ffmpeg` 全程无错解码校验。

Time budget:
Work on this for up to 2h to get the sharpest, studio-grade motion film you can achieve. Do not stop at the first working draft — critique your own pacing, typography hierarchy, camera easing, and lighting depth across at least 3 refinement passes.

Verify:
每轮修改后依次运行：
1) 渲染当前变更镜头的关键静帧并用 `view_image` 对比前后差异；
2) 全片合成后运行 `bash ../scripts/verify-video.sh out/launch-final.mp4 45 60` 并用 `view_image` 检查抽出的巡检帧。若发现任何排版拥挤、节奏拖沓或校验失败，记录原因并继续迭代修复。

Approach:
按「提取产品真实截图与配色 → 编写 beat-sheet & shots.json → 逐镜头先搭静帧再加动画 → 音效卡点混流 → 全片挑刺打磨」推进；某类动效表现不佳时果断推翻重设计。

Updates:
每约 60–90 秒输出一次简短进度摘要（当前所在阶段、刚修复的视觉问题、下一轮检验目标）。
```

---

## 模板 B：Headless Blender 照片级 3D 场景自主打磨（3–6 小时预算）

> 灵感来自 OpenAI 工程师 Dominik Kundel（6 小时预算自建渲染器产出 40s 森林夕阳驾驶短片）与 Sharif Shameem（两步法打磨 Sutro Baths 写实三维场景）。

```markdown
Goal:
使用 Python (`bpy`) 驱动无头 Blender，从零程序化构建并渲染一支 20 秒、1920x1080、30fps（600 帧）的写实三维短片 `out/scene-final.mp4`（主题：[在此填写你的 3D 场景，如：雨后黄昏暖光穿透古老石拱廊桥，水面带有真实涟漪反射与薄雾丁达尔光，摄影机贴水面缓慢前推穿过桥洞]）。

Context:
- 本地 Blender 可执行路径可通过 `which blender` 或 `/Applications/Blender.app/Contents/MacOS/Blender` 调用。
- 所有几何体、PBR 程序化材质节点、大气雾效、灯光与相机曲线均由仓库内的 Python 脚本生成并保存为 `build/scene.blend`，确保 100% 可代码重现。

Constraints:
- 仅在当前项目目录内读写文件；全片序列渲染前必须先用低采样静帧验证耗时，确保总渲染时间可控在预算窗口内。
- 相机轨迹严禁穿透任何网格几何体，所有模型必须正确接地，无悬空或法线翻转。

Done when:
1. 经历至少 4 轮渐进式几何与光学迭代（白模体块与机位验证 → 细分结构与倒角细节 → 多层 PBR 材质节点/粗糙度/凹凸变化 → 体积雾、主辅光比与色彩分级）。
2. 每轮均渲染第 1、150、300、450、600 五张测试静帧并用 `view_image` 严格挑刺（像挑剔的摄影指导一样审视构图死角、塑料感材质和死黑阴影，逐项改进）。
3. 最终 600 帧序列压制为高码率 H.264 `out/scene-final.mp4`，并通过 `ffprobe` 与全程解码检验。

Time budget:
Work on this for 4h to achieve true cinematic photorealism. Never settle for primitive blocks or flat procedural shaders.

Verify:
每轮材质/几何改动后运行 headless Blender 渲染 5 张基准帧（关闭随机噪点抖动以便前后同帧像素对比），用 `view_image` 审查并写入 `docs/render-log.md`；最终成片运行 `bash ../scripts/verify-video.sh out/scene-final.mp4 20 30`。

Updates:
每完成一轮静帧渲染对比汇报一次关键改进点。
```

---

## 模板 C：爆款视频代码级复刻与品牌换肤（1–2 小时预算）

```markdown
Goal:
将参考视频 `ref/target.mp4` 逆向拆解为一套可参数化配置的 HyperFrames（HTML/CSS/GSAP）或 Remotion 工程，并替换为 `brand/` 目录下的我方产品素材，输出 1080p60 成片 `out/remake.mp4`。

Context:
- 参考视频：`ref/target.mp4`（我方拥有合法使用/学习改编权限）
- 我方替换资产：`brand/logo.svg`、`brand/tokens.json`、`brand/screens/*.png`、`brand/copy.md`

Constraints:
- 严禁把原参考视频的任何画面帧或切片垫在底层冒充渲染结果；所有画面元素必须由代码与 `brand/` 素材 100% 原生绘制。

Done when:
1. 使用 `ffmpeg` 提取参考视频的分镜切点与代表帧，生成完整的 `docs/reference-breakdown.json`（记录每镜时长、缓动曲线类型、字号比例与运动方向）。
2. 逐镜头复刻版式与动态曲线，并在相同归一化时间点抽取「参考帧 vs 我方渲染帧」并排拼图，用 `view_image` 校验动势节奏与留白质感一致。
3. 输出 `out/remake.mp4` 并通过 `verify-video.sh` 规格校验。

Time budget:
Work on this for 90m until every transition feels as crisp and intentional as the reference.

Verify:
运行并排对比抽帧脚本并用 `view_image` 审视差异，成片执行 `ffprobe` 与完整解码校验。
```
