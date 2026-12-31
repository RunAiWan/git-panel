#!/bin/sh
# GitFlow 工作台 (git-panel) — Antigravity 插件一键安装脚本 (macOS / Linux)
set -e

REPO="https://github.com/RunAiWan/git-panel.git"
MIRROR="https://ghfast.top/$REPO"
ARCHIVE="https://codeload.github.com/RunAiWan/git-panel/tar.gz/refs/heads/main"
DEST="$HOME/.gemini/config/plugins/git-panel"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/git-panel-install.XXXXXX" 2>/dev/null || mktemp -d)"
SRC=""

cleanup() {
  rm -rf "$TMP"
}
trap cleanup EXIT INT TERM

echo "==> 正在获取 GitFlow 工作台 (git-panel) ..."

if command -v git >/dev/null 2>&1; then
  if ! git clone --depth 1 "$REPO" "$TMP/repo" >/dev/null 2>&1; then
    echo "    直连 GitHub 失败，尝试镜像下载..."
    rm -rf "$TMP/repo"
    if ! git clone --depth 1 "$MIRROR" "$TMP/repo" >/dev/null 2>&1; then
      echo "错误：无法克隆仓库，请检查网络后重试。" >&2
      exit 1
    fi
  fi
  SRC="$TMP/repo"
else
  echo "    未检测到 git，改用压缩包下载..."
  if ! curl -fsSL "$ARCHIVE" -o "$TMP/src.tar.gz"; then
    echo "错误：无法下载插件压缩包，请检查网络后重试。" >&2
    exit 1
  fi
  mkdir -p "$TMP/repo"
  tar -xzf "$TMP/src.tar.gz" -C "$TMP/repo" --strip-components=1
  SRC="$TMP/repo"
fi

if [ ! -f "$SRC/plugin.json" ] || [ ! -d "$SRC/sidecars/git_panel" ]; then
  echo "错误：下载的仓库内容不完整（缺少 plugin.json 或 sidecars/git_panel）。" >&2
  exit 1
fi

echo "==> 正在安装到 $DEST ..."
rm -rf "$DEST"
mkdir -p "$DEST/assets" "$DEST/sidecars"
cp "$SRC/plugin.json" "$DEST/plugin.json"
if [ -f "$SRC/assets/logo.svg" ]; then
  cp "$SRC/assets/logo.svg" "$DEST/assets/logo.svg"
fi
cp -R "$SRC/sidecars/." "$DEST/sidecars/"

VERSION="$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$SRC/plugin.json" | head -n 1)"
echo ""
echo "安装完成！GitFlow 工作台${VERSION:+ v$VERSION} 已安装到 Antigravity 插件目录。"
echo "请重启 Antigravity（或重新打开插件面板）生效。"
