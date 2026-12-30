#!/usr/bin/env bash
# [INPUT]: 依赖系统 ffprobe 与 ffmpeg，接收目标 MP4 路径、期望时长(秒)与期望帧率(可选)
# [OUTPUT]: 校验解码完整性与流参数，并在视频同级 qa-frames/ 导出 5 张均匀时间戳关键帧 PNG
# [POS]: scripts/ 的自动化成片验收器，可直接作为 Codex Persistent Mode 的 Verify 门禁命令
# [PROTOCOL]: 变更时更新此头部然后检查 AGENTS.md

set -euo pipefail

VIDEO_PATH="${1:-}"
EXPECTED_SEC="${2:-}"
EXPECTED_FPS="${3:-}"

if [ -z "$VIDEO_PATH" ] || [ ! -f "$VIDEO_PATH" ]; then
  echo "❌ 用法: bash scripts/verify-video.sh <video.mp4> [expected_seconds] [expected_fps]"
  exit 1
fi

echo "==> [1/4] 读取音视频流元数据: $VIDEO_PATH"
ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_type,codec_name,width,height,r_frame_rate,nb_frames -of default=noprint_wrappers=1 "$VIDEO_PATH"

echo "==> [2/4] 执行全流程无损解码校验..."
ffmpeg -v error -i "$VIDEO_PATH" -f null -
echo "✓ 全流解码零报错"

check_specs() {
  local actual_dur actual_fps
  actual_dur="$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$VIDEO_PATH")"
  actual_fps="$(ffprobe -v error -select_streams v:0 -show_entries stream=r_frame_rate -of default=nw=1:nk=1 "$VIDEO_PATH")"
  if [ -n "$EXPECTED_SEC" ]; then
    awk -v a="$actual_dur" -v e="$EXPECTED_SEC" 'BEGIN { if (a - e > 0.5 || e - a > 0.5) { printf "❌ 时长偏差过大: 实际 %.2fs vs 期望 %ss\n", a, e; exit 1 } }'
  fi
  if [ -n "$EXPECTED_FPS" ] && [ "$actual_fps" != "${EXPECTED_FPS}/1" ]; then
    echo "❌ 帧率不匹配: 实际 $actual_fps vs 期望 ${EXPECTED_FPS}/1"
    exit 1
  fi
}

echo "==> [3/4] 核对时长与帧率契约..."
check_specs
echo "✓ 规格校验通过"

extract_qa_frames() {
  local out_dir dur
  out_dir="$(dirname "$VIDEO_PATH")/qa-frames"
  mkdir -p "$out_dir"
  dur="$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$VIDEO_PATH")"
  for pct in 0.02 0.25 0.50 0.75 0.96; do
    local ts
    ts="$(awk -v d="$dur" -v p="$pct" 'BEGIN { printf "%.2f", d * p }')"
    ffmpeg -y -v error -ss "$ts" -i "$VIDEO_PATH" -frames:v 1 "$out_dir/frame_${ts}s.png"
  done
  echo "✓ 已抽取 5 张巡检关键帧至: $out_dir (请用 view_image 逐张核查排版与穿模)"
}

echo "==> [4/4] 抽取关键时间点巡检帧..."
extract_qa_frames
