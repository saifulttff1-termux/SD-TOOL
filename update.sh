#!/data/data/com.termux/files/usr/bin/bash

REPO="https://raw.githubusercontent.com/saifulttff1-termux/SD-TOOL/main"

echo ""
echo "================================"
echo "          SD TOOL"
echo "       UPDATE SYSTEM"
echo "      DEVELOPED BY SAIFUL"
echo "================================"
echo ""

if ! command -v curl >/dev/null 2>&1; then
    echo "Installing curl..."
    pkg install curl -y
fi

echo "Checking for updates..."
TEMP_FILE="$(mktemp)"

if curl -fL "$REPO/sdtool.sh" -o "$TEMP_FILE"; then
    if bash -n "$TEMP_FILE"; then
        install -m 755 "$TEMP_FILE" "$PREFIX/bin/tiktokdl"
        echo ""
        echo "SD TOOL updated successfully!"
    else
        echo "Update file contains a syntax error."
    fi
else
    echo "Update failed. Check your internet connection."
fi

rm -f "$TEMP_FILE"
echo ""
