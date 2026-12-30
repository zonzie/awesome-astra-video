# Codex `$200` Pro 满血配置与运行指南

ChatGPT Pro（`$200`/月）在 GPT-6.3 Astra 发布后将使用配额扩充了 **3 倍**，并开放了完整的 **Codex 本地/云端执行 + Persistent Mode（持久推理）**。要把这 `$200` 的视频生产力吃干榨净，先把底座配对。

---

## 1. 版本基线与模型配置

1. **CLI 版本要求**：
   - `v0.177.3+`：默认模型切换为 `gpt-6.3-astra`。
   - `v0.178.0+`：正式支持 `/goal`、`/persistent` 切换以及 `/plugins` 插件市场，且 Skill 发现机制改为仅读取 Skill 名称与路径（命名直观的 Skill 更容易被精准按需加载）。
2. **推荐 Codex Profile（`~/.codex/config.toml` 或独立 Profile）**：
   OpenAI 官方评测指出，**在 `medium` 推理档位下，GPT-6.3 Astra 在核心编码与视觉设计基准上能同时拿到高分与最低单任务成本**；日常搭建场景无需盲目锁死 `max`。

```toml
# 在 ~/.codex/config.toml 中配置视频工作流 Profile
[profiles.astra]
model = "gpt-6.3-astra"
model_reasoning_effort = "medium"

[profiles.astra-heavy]
model = "gpt-6.3-astra"
model_reasoning_effort = "high"
```

启动命令：
```bash
codex -p astra
```

> **迁移提示**：GPT-6.3 Astra 已移除 6.2 时代的 `Pro` 与 `Ultrafast` 档位；同时 OpenAI 官方迁移指南建议**逐步删掉为旧模型写的冗长格式/前端套话规则**，只保留硬边界与验收标准。

---

## 2. 推理档位与 Persistent Mode（持久模式）选型

| 模式 / 档位 | 适用视频环节 | 开启方式 | 注意事项 |
|---|---|---|---|
| **Medium（日常主力）** | 拆解分镜、编写 Remotion/HyperFrames 组件、调字幕、FFmpeg 混流 | `codex -p astra` 或 `/model` 选择 | 速度比 6.2 提升约 25%，性价比最高 |
| **High / Extra High** | 单文件复杂 WebGL 着色器、Three.js 物理模拟、音乐/乐谱程序化合成 | `/model` 调高推理档位 | 适合需要一次性算准数学/空间坐标的单轮重任务 |
| **Persistent Mode ($\infty$)** | 整支 30–120s 宣传片端到端制作、Blender 复杂建模打光迭代、自建 C++ 渲染器 | **CLI (`0.178+`)**：先单独输入 `/goal` 回车，再发任务（或 `/persistent`）；<br>**桌面端**：`Settings > General` 开启 Persistent mode，点模型旁 `∞` 按钮 | **不可与固定 `reasoning_effort` 同时指定**；必须提供会失败的自动验收脚本（如 `scripts/verify-video.sh`），否则 Agent 无收敛锚点 |

### Persistent Mode 避坑三原则
1. **无验收器不开启**：Persistent Mode 的本质是「修改 → 运行检查 → 失败则换思路重试」。做视频时，务必让它在每轮渲染后执行 `ffprobe` 校验 + 关键帧截图比对。
2. **明确划定目录边界**：OpenAI System Card 明确提到 GPT-6.3 Astra 自主行动意愿极强，有时会顺手改动工作区里无关的本地文件。务必在专属项目文件夹或 Git 分支中运行，并在 Brief 中写清 `Constraints`。
3. **CLI 交互细节**：在 Codex CLI `0.178+` 中，要**单独输入 `/goal` 并回车**后再粘贴任务描述（若直接敲 `/goal 任务内容` 会被当作普通文本发送）；长跑睡眠等待期间状态显示 `Resting` 时不消耗模型 Token，按 `Tab` 可中途纠偏方向。

---

## 3. 如何让 Astra「看见并听见」自己渲染的视频

GPT-6.3 Astra 具备强大的原生音视频理解能力，但在 **API / ChatGPT 桌面端** 与 **Codex CLI** 中的喂法不同：

### 路径 A：Codex CLI 本地闭环（最常用）
截至 Codex CLI `0.178`，终端会话暂不直接吞入整段 `.mp4` 二进制流，标准做法是让 Agent 调用 `ffmpeg` 把关键时间点抽成带时间戳的 PNG，再用内置 `view_image` 逐张审片：

```bash
# 使用本仓库自带脚本：自动校验编码参数并抽取首/25%/50%/75%/尾 5 张关键帧到 out/qa-frames/
bash scripts/verify-video.sh out/final.mp4 15 30
```

在 Prompt 末尾加上一句：
> `渲染后运行 verify-video.sh，并用 view_image 逐张检查抽取的关键帧是否存在文字裁切、穿模、空屏或跳帧；发现问题立即定位对应帧区间修复并重渲同一帧对比。`

### 路径 B：ChatGPT 桌面端 / Responses API（原生音画同审）
- **ChatGPT 桌面端 / Web**：直接把本地渲染出的 `out/draft.mp4` 拖进启用了 `GPT-6.3 Astra` 的对话框，问它：
  > `请结合画面与音轨审阅这支草稿：列出所有动作与音乐鼓点没对齐的时间戳、镜头衔接生硬的地方，以及文字停留时间不足以读完的片段，并给出精确到帧号的修改补丁。`
- **Responses API (`video_read` & 原生音频)**：
  - 通过 Files API 上传视频（最高 512 MB）并挂载内置 `video_read` 工具，Astra 会自主以动态帧率抽查可疑区间并同步听取音轨。
  - 单独发送音频（旁白/BGM）给 Responses API 时，单文件上限为 **64 MiB / 20 分钟**（超出报 `audio_too_large`，长音频需分段切片）。
  - API 定价参考：输入 `$8 / 1M tokens`，输出 `$40 / 1M tokens`（超过 `272K` 输入上下文后按长上下文 `$16 / $60` 计费），单次 `max_output_tokens` 最高支持 `128,000`。
