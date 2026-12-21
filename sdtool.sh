#!/data/data/com.termux/files/usr/bin/bash

# =================================
# SD TOOL v2.4
# PREMIUM TIKTOK DOWNLOADER
# DEVELOPED BY SAIFUL
# =================================

OUT="$HOME/storage/shared/Movies/TikTok"

clear

PURPLE='\033[1;35m'
CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
WHITE='\033[1;37m'
RESET='\033[0m'

while true; do
    clear

    echo -e "${PURPLE}"
    echo "  ███████╗██████╗     ████████╗ ██████╗  ██████╗ ██╗"
    echo "  ██╔════╝██╔══██╗    ╚══██╔══╝██╔═══██╗██╔═══██╗██║"
    echo "  ███████╗██║  ██║       ██║   ██║   ██║██║   ██║██║"
    echo "  ╚════██║██║  ██║       ██║   ██║   ██║██║   ██║██║"
    echo "  ███████║██████╔╝       ██║   ╚██████╔╝╚██████╔╝██║"
    echo "  ╚══════╝╚═════╝        ╚═╝    ╚═════╝  ╚═════╝ ╚═╝"
    echo -e "${RESET}"

    echo -e "${CYAN}          PREMIUM TOOLKIT${RESET}"
    echo -e "${YELLOW}          DEVELOPED BY SAIFUL${RESET}"
    echo ""
    echo -e "${GREEN}      TIKTOK VIDEO DOWNLOADER${RESET}"
    echo -e "${WHITE}----------------------------------------${RESET}"
    echo ""
    echo -e "${CYAN}Save Location: Movies/TikTok${RESET}"
    echo ""
    echo -e "${YELLOW}Paste TikTok video URL:${RESET}"
    echo ""
    read -r -p "URL: " URL

    if [ -z "$URL" ]; then
        echo -e "${RED}No URL entered!${RESET}"
        sleep 2
        continue
    fi

    mkdir -p "$OUT"

    echo ""
    echo -e "${CYAN}Downloading... Please wait.${RESET}"
    echo ""

    if yt-dlp --no-playlist --progress -P "$OUT" "$URL"; then
        echo ""
        echo -e "${GREEN}Download command completed!${RESET}"
        termux-media-scan "$OUT" >/dev/null 2>&1 || true
    else
        echo ""
        echo -e "${RED}Download failed. Try another link later.${RESET}"
    fi

    echo ""
    echo -e "${YELLOW}1. Download another video${RESET}"
    echo -e "${YELLOW}2. Exit${RESET}"
    echo ""
    read -r -p "Choose: " CHOICE

    case "$CHOICE" in
        1) continue ;;
        2) exit 0 ;;
        *) exit 0 ;;
    esac
done
