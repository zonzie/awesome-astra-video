/* [INPUT]: 依赖 playwright (chromium) 与系统 ffmpeg，接收本地 HTML 路径、输出 MP4 路径、秒数与宽高参数
   [OUTPUT]: 录制并转码输出高画质 H.264 MP4 视频文件，同时捕获页面控制台错误
   [POS]: scripts/ 的单页 HTML 转视频无头录制器，服务于管线四（单文件 WebGL/Canvas 直出 MP4）
   [PROTOCOL]: 变更时更新此头部然后检查 AGENTS.md */

import { execFileSync } from "node:child_process";
import { mkdtempSync, readdirSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import { pathToFileURL } from "node:url";

function parseArgs(argv) {
  const [htmlPath, outMp4, sec = "15", w = "1920", h = "1080"] = argv.slice(2);
  if (!htmlPath || !outMp4) {
    console.error("用法: node scripts/record-html-to-mp4.mjs <input.html> <out.mp4> [seconds=15] [width=1920] [height=1080]");
    process.exit(1);
  }
  return { htmlPath, outMp4, seconds: Number(sec), width: Number(w), height: Number(h) };
}

async function captureWebm(opts, videoDir) {
  const { chromium } = await import("playwright");
  const browser = await chromium.launch({ channel: process.env.RECORD_CHANNEL || undefined });
  const context = await browser.newContext({
    viewport: { width: opts.width, height: opts.height },
    recordVideo: { dir: videoDir, size: { width: opts.width, height: opts.height } },
  });
  const page = await context.newPage();
  page.on("pageerror", (err) => console.error("[pageerror]", err.message));
  await page.goto(pathToFileURL(path.resolve(opts.htmlPath)).href, { waitUntil: "load" });
  await page.waitForTimeout(opts.seconds * 1000);
  await context.close();
  await browser.close();
}

function transcodeToMp4(videoDir, outMp4, seconds) {
  const webmFile = readdirSync(videoDir).find((f) => f.endsWith(".webm"));
  if (!webmFile) throw new Error("未找到 Playwright 录制的 WebM 临时文件");
  execFileSync("ffmpeg", [
    "-y", "-i", path.join(videoDir, webmFile),
    "-t", String(seconds),
    "-c:v", "libx264", "-pix_fmt", "yuv420p", "-crf", "18", "-preset", "fast",
    path.resolve(outMp4),
  ], { stdio: "inherit" });
}

async function main() {
  const opts = parseArgs(process.argv);
  const tmpVideoDir = mkdtempSync(path.join(tmpdir(), "astra-rec-"));
  try {
    await captureWebm(opts, tmpVideoDir);
    transcodeToMp4(tmpVideoDir, opts.outMp4, opts.seconds);
    console.log(`✅ 录制完成: ${path.resolve(opts.outMp4)}`);
  } finally {
    rmSync(tmpVideoDir, { recursive: true, force: true });
  }
}

main();
