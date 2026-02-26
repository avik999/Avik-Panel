#!/usr/bin/env bash
# ==========================================================
#  AVIKDEV CLOUD SYSTEM | 3S UPLINK CORE
#  AUTHOR: AVIKDEV
# ==========================================================
set -euo pipefail

# --- AVIKDEV UI THEME ---
R='\033[1;31m'
G='\033[1;32m'
Y='\033[1;33m'
C='\033[1;36m'
W='\033[1;37m'
DG='\033[1;90m'
NC='\033[0m'

# --- CONFIG ---
VERSION="3S-V1"
NODE_IP="$(curl -s ifconfig.me || echo '127.0.0.1')"

draw_banner() {
    clear
    echo -e "${G}"
    cat << "EOF"
 █████╗ ██╗   ██╗██╗██╗  ██╗██████╗ ███████╗██╗   ██╗
██╔══██╗██║   ██║██║██║ ██╔╝██╔══██╗██╔════╝██║   ██║
███████║██║   ██║██║█████╔╝ ██║  ██║█████╗  ██║   ██║
██╔══██║╚██╗ ██╔╝██║██╔═██╗ ██║  ██║██╔══╝  ╚██╗ ██╔╝
██║  ██║ ╚████╔╝ ██║██║  ██╗██████╔╝███████╗ ╚████╔╝ 
╚═╝  ╚═╝  ╚═══╝  ╚═╝╚═╝  ╚═╝╚═════╝ ╚══════╝  ╚═══╝  

            >>>  AVIKDEV SECURE CORE  <<<
EOF
    echo -e "${NC}"
    echo -e "   ${R}──[ ${W}AVIKDEV ${VERSION}${R} ]${NC}${DG}────────────────────────────${NC}"
    echo -e "   ${DG}NODE:${NC} ${W}$NODE_IP${NC}  ${R}│${NC}  ${DG}STATUS:${NC} ${G}ONLINE${NC}"
    echo ""
}

draw_banner

echo -e "${Y}Initializing Avikdev System...${NC}"
sleep 1
echo -e "${G}[✔] Environment Ready${NC}"
sleep 1

echo ""
echo -e "${C}Launching Control Interface...${NC}"
sleep 1

# ===== SIMPLE MENU =====
while true; do
echo ""
echo -e "${W}[1] System Info"
echo "[2] Update Server"
echo "[3] Install Docker"
echo "[4] Exit${NC}"
echo ""
read -p "Select Option: " opt

case $opt in
1)
    echo ""
    echo -e "${C}System Information:${NC}"
    uname -a
    ;;
2)
    echo ""
    echo -e "${Y}Updating System...${NC}"
    apt update -y && apt upgrade -y
    ;;
3)
    echo ""
    echo -e "${Y}Installing Docker...${NC}"
    curl -fsSL https://get.docker.com | bash
    ;;
4)
    exit 0
    ;;
*)
    echo "Invalid option"
    ;;
esac
done
