#!/data/data/com.termux/files/usr/bin/bash

echo ""
echo "================================"
echo "          SD TOOL"
echo "        UNINSTALLER"
echo "      DEVELOPED BY SAIFUL"
echo "================================"
echo ""

read -r -p "Are you sure you want to uninstall SD TOOL? (y/n): " CONFIRM

if [ "$CONFIRM" = "y" ] || [ "$CONFIRM" = "Y" ]; then
    rm -f "$PREFIX/bin/tiktokdl"
    echo ""
    echo "SD TOOL has been removed."
    echo "Your downloaded videos are safe."
else
    echo ""
    echo "Uninstall cancelled."
fi

echo ""
