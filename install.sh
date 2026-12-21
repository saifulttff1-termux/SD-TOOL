#!/data/data/com.termux/files/usr/bin/bash

# =================================
# SD TOOL - INSTALLER
# DEVELOPED BY SAIFUL
# =================================

set -e

REPO="https://raw.githubusercontent.com/saifulttff1-termux/SD-TOOL/main"
INSTALL_DIR="$PREFIX/bin"

echo ""
echo "================================"
echo "          SD TOOL"
echo "      PREMIUM TOOLKIT"
echo "      DEVELOPED BY SAIFUL"
echo "================================"
echo ""

if [ -z "$PREFIX" ]; then
    echo "ERROR: Please run this inside Termux."
    exit 1
fi

echo "[1/4] Updating Termux packages..."
pkg update -y

echo "[2/4] Installing required packages..."
pkg install -y curl yt-dlp ffmpeg termux-api

echo "[3/4] Setting up storage..."
termux-setup-storage

mkdir -p "$INSTALL_DIR"

echo "[4/4] Downloading SD TOOL..."
if ! curl -fL "$REPO/sdtool.sh" -o "$INSTALL_DIR/tiktokdl"; then
    echo ""
    echo "ERROR: Could not download SD TOOL."
    echo "Please try again later."
    exit 1
fi

chmod +x "$INSTALL_DIR/tiktokdl"

echo ""
echo "================================"
echo "       INSTALLATION DONE!"
echo "================================"
echo ""
echo "Run SD TOOL using this command:"
echo ""
echo "       tiktokdl"
echo ""
echo "================================"
