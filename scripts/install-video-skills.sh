#!/usr/bin/env bash
# [INPUT]: 依赖本机 npx (skills CLI) 与 git 环境，接收模式参数 (--core | --3d | --all)
# [OUTPUT]: 将精选视频/3D/动效 Agent Skills 全局安装至 ~/.agents/skills 及 ~/.codex/skills
# [POS]: scripts/ 的环境初始化器，供 Codex $200 Pro 用户一键配齐视频技能底座
# [PROTOCOL]: 变更时更新此头部然后检查 AGENTS.md

set -euo pipefail

MODE="${1:---core}"

install_core() {
  echo "==> [1/3] 安装核心视频底座 Skills (HyperFrames, Remotion, Shotcraft, Talkcraft)..."
  npx -y skills@latest add heygen-com/hyperframes -g -y
  npx -y skills@latest add remotion-dev/skills -g -y
  npx -y skills@latest add Vincentwei1021/video-shotcraft -g -y
  npx -y skills@latest add Vincentwei1021/video-talkcraft -g -y
}

install_astra_101() {
  echo "==> [2/3] 安装 GPT-6.3 Astra 官方实践技能包 (101-percent-of-astra-6.3)..."
  local tmp_dir
  tmp_dir="$(mktemp -d)"
  git clone --depth 1 https://github.com/51bodila/101-percent-of-astra-6.3 "$tmp_dir/astra101"
  (cd "$tmp_dir/astra101" && bash install.sh)
  rm -rf "$tmp_dir"
}

install_extra() {
  echo "==> [3/3] 安装 3D 导演、Blender、GSAP、Three.js、Earshot 代码音效与 FFmpeg 技能..."
  npx -y skills@latest add el4cteo/blender-skills -g -y
  npx -y skills@latest add cloudai-x/threejs-skills -g -y
  npx -y skills@latest add greensock/gsap-skills -g -y
  npx -y skills@latest add leonxlnx/earshot -g -y
  npx -y skills@latest add digitalsamba/agent-video-toolkit -g -y
  if [ ! -d "$HOME/.agents/skills/astra-animation" ]; then
    git clone --depth 1 https://github.com/systoai-design/astra-animation "$HOME/.agents/skills/astra-animation"
  fi
}

case "$MODE" in
  --core)
    install_core
    install_astra_101
    ;;
  --3d)
    install_extra
    ;;
  --all)
    install_core
    install_astra_101
    install_extra
    ;;
  *)
    echo "用法: bash scripts/install-video-skills.sh [--core | --3d | --all]"
    exit 1
    ;;
esac

echo "✅ 视频 Agent Skills 安装完成！建议运行 'codex -p astra' 开启新会话。"
