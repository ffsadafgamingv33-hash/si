#!/bin/bash

# ================
# SAFE ANIMATED SYSTEM FETCH
# No internet, no curl
# ================

# Colors
RED="\e[31m"
GREEN="\e[32m"
CYAN="\e[36m"
YELLOW="\e[33m"
NC="\e[0m"

clear

# Spinner
spin() {
    chars="/-\|"
    for i in {1..15}; do
        for c in $chars; do
            printf "\r${CYAN}Loading %s ${NC}" "$c"
            sleep 0.05
        done
    done
    printf "\r                \r"
}

# Progress bar
progress() {
    printf "${CYAN}["
    for i in {1..20}; do
        printf "█"
        sleep 0.03
    done
    printf "]${NC}\n"
}

# Logo
echo -e "${CYAN}"
echo " ███████╗ █████╗ ███████╗███████╗"
echo " ██╔════╝██╔══██╗██╔════╝██╔════╝"
echo " █████╗  ███████║███████╗█████╗  "
echo " ██╔══╝  ██╔══██║╚════██║██╔══╝  "
echo " ██║     ██║  ██║███████║███████╗"
echo " ╚═╝     ╚═╝  ╚═╝╚══════╝╚══════╝"
echo -e "${NC}"

spin
progress

# Reveal function
show() {
    echo -e "$1"
    sleep 0.15
}

show "${GREEN}👤 User:${NC} $(whoami)"
show "${GREEN}🖥 Host:${NC} $(hostname)"
show "${GREEN}🐧 OS:${NC} $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')"
show "${GREEN}⚙ Kernel:${NC} $(uname -r)"
show "${GREEN}⏱ Uptime:${NC} $(uptime -p)"
show "${GREEN}🧩 Arch:${NC} $(uname -m)"

echo ""
show "${YELLOW}🧠 CPU"
lscpu | grep -E "Model name|CPU\(s\)|Thread|Core|MHz"

echo ""
show "${YELLOW}💾 RAM"
free -h

echo ""
show "${YELLOW}🔁 Swap"
swapon --show || echo "No swap"

echo ""
show "${YELLOW}📀 Disk"
df -h --total

echo ""
show "${YELLOW}📦 Inode"
df -i

echo ""
show "${YELLOW}📁 Mounts"
lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINT

echo ""
show "${YELLOW}🌐 Network"
ip -br a

echo ""
show "${YELLOW}🌡 Temperature"
if command -v sensors >/dev/null; then
    sensors
else
    echo "lm-sensors not installed"
fi

echo ""
show "${YELLOW}🔥 Top Processes"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 10

echo ""
echo -e "${GREEN}✔ Animated Safe Scan Complete${NC}"
