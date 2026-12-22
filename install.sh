#!/bin/sh
set -eu

REPO="LeeOhho/AIBro-releases"
FEED_URL="https://raw.githubusercontent.com/${REPO}/main/update.json"
APP_DEST="/Applications/AI Bro.app"

if [ "$(uname -s)" != "Darwin" ] || [ "$(uname -m)" != "arm64" ]; then
  echo "AI Bro 仅支持 Apple Silicon (M 系列) macOS 14 或更高版本。" >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

echo "→ 正在获取 AI Bro 最新版本信息..."
curl -fsSL "$FEED_URL" -o "$TMP_DIR/update.json"

VERSION="$(/usr/bin/plutil -extract version raw -o - "$TMP_DIR/update.json")"
if [ "$VERSION" = "3.5.1" ] || [ "$VERSION" = "3.7.1" ]; then
  # Only the native updater needs an intermediate bundle.
  /usr/bin/plutil -extract stable json -o "$TMP_DIR/stable.json" "$TMP_DIR/update.json"
  mv "$TMP_DIR/stable.json" "$TMP_DIR/update.json"
  VERSION="$(/usr/bin/plutil -extract version raw -o - "$TMP_DIR/update.json")"
fi
ARCHIVE_URL="$(/usr/bin/plutil -extract archiveURL raw -o - "$TMP_DIR/update.json")"
EXPECTED_SHA="$(/usr/bin/plutil -extract sha256 raw -o - "$TMP_DIR/update.json")"

echo "→ 正在下载 AI Bro v${VERSION}..."
curl -fL --progress-bar "$ARCHIVE_URL" -o "$TMP_DIR/aibro.tar.gz"

ACTUAL_SHA="$(/usr/bin/shasum -a 256 "$TMP_DIR/aibro.tar.gz" | awk '{print $1}')"
if [ "$ACTUAL_SHA" != "$EXPECTED_SHA" ]; then
  echo "✗ SHA-256 校验失败，已取消安装。" >&2
  exit 1
fi
echo "✓ SHA-256 校验通过 (${ACTUAL_SHA})"

mkdir -p "$TMP_DIR/extracted"
/usr/bin/tar -xzf "$TMP_DIR/aibro.tar.gz" -C "$TMP_DIR/extracted"

if [ ! -x "$TMP_DIR/extracted/AI Bro.app/Contents/MacOS/AIBro" ]; then
  echo "✗ 安装包结构校验失败。" >&2
  exit 1
fi
if ! /usr/bin/codesign --verify --deep --strict "$TMP_DIR/extracted/AI Bro.app" >/dev/null 2>&1; then
  echo "✗ 代码签名完整性校验失败。" >&2
  exit 1
fi

echo "→ 正在安装到 /Applications/AI Bro.app..."
if [ ! -w "/Applications" ]; then
  echo "✗ 当前账户对 /Applications 无写入权限，请使用管理员账户或在终端前加 sudo 运行。" >&2
  exit 1
fi
if /usr/bin/pgrep -f "/Applications/AI Bro.app/Contents/MacOS/AIBro" >/dev/null 2>&1; then
  /usr/bin/pkill -TERM -f "/Applications/AI Bro.app/Contents/MacOS/AIBro" >/dev/null 2>&1 || true
  WAIT=0
  while /usr/bin/pgrep -f "/Applications/AI Bro.app/Contents/MacOS/AIBro" >/dev/null 2>&1 && [ "$WAIT" -lt 25 ]; do
    WAIT=$((WAIT + 1))
    sleep 0.2
  done
fi

BACKUP="/Applications/.AIBro.install-backup.$$.backup"
if [ -d "$APP_DEST" ]; then
  mv "$APP_DEST" "$BACKUP"
fi

if mv "$TMP_DIR/extracted/AI Bro.app" "$APP_DEST"; then
  /usr/bin/xattr -dr com.apple.quarantine "$APP_DEST" 2>/dev/null || true
  rm -rf "$BACKUP" 2>/dev/null || true
else
  [ -d "$BACKUP" ] && mv "$BACKUP" "$APP_DEST" 2>/dev/null || true
  echo "✗ 写入 /Applications 失败，请检查目录权限。" >&2
  exit 1
fi

echo "✓ AI Bro v${VERSION} 安装完成，正在启动（常驻顶部菜单栏）..."
if [ "$(id -u)" = "0" ] && [ -n "${SUDO_USER:-}" ]; then
  /usr/bin/su - "$SUDO_USER" -c "/usr/bin/open -a '$APP_DEST'"
else
  /usr/bin/open -a "$APP_DEST"
fi
