#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
NC='\033[0m'

clear

echo -e "${CYAN}"
echo " ███████╗██╗   ██╗███████╗████████╗███████╗███╗   ███╗"
echo " ██╔════╝╚██╗ ██╔╝██╔════╝╚══██╔══╝██╔════╝████╗ ████║"
echo " ███████╗ ╚████╔╝ ███████╗   ██║   █████╗  ██╔████╔██║"
echo " ╚════██║  ╚██╔╝  ╚════██║   ██║   ██╔══╝  ██║╚██╔╝██║"
echo " ███████║   ██║   ███████║   ██║   ███████╗██║ ╚═╝ ██║"
echo " ╚══════╝   ╚═╝   ╚══════╝   ╚═╝   ╚══════╝╚═╝     ╚═╝"
echo -e "${NC}"

echo -e "${GREEN}🖥️  Hostname:${NC} $(hostname)"
echo -e "${GREEN}👤 User:${NC} $(whoami)"
echo -e "${GREEN}🧠 OS:${NC} $(lsb_release -d | cut -f2)"
echo -e "${GREEN}🐧 Kernel:${NC} $(uname -r)"
echo -e "${GREEN}🧩 Architecture:${NC} $(uname -m)"
echo -e "${GREEN}⏱️  Uptime:${NC} $(uptime -p)"
echo -e "${GREEN}🖥️  Shell:${NC} $SHELL"
echo ""

echo -e "${YELLOW}📊 CPU Info${NC}"
lscpu | grep -E "Model name|CPU\(s\)|Thread|Core|MHz"

echo ""
echo -e "${YELLOW}💾 Memory${NC}"
free -h

echo ""
echo -e "${YELLOW}🧠 Swap${NC}"
swapon --show

echo ""
echo -e "${YELLOW}📀 Disk Usage${NC}"
df -h --total

echo ""
echo -e "${YELLOW}📦 Inode Usage${NC}"
df -i

echo ""
echo -e "${YELLOW}📁 Mounted Drives${NC}"
lsblk -o NAME,SIZE,TYPE,MOUNTPOINT,FSTYPE

echo ""
echo -e "${YELLOW}🌡️ CPU Temperature${NC}"
if command -v sensors &> /dev/null; then
  sensors
else
  echo "sensors not installed"
fi

echo ""
echo -e "${YELLOW}📡 Network${NC}"
ip -br a

echo ""
echo -e "${YELLOW}⚡ Disk IO${NC}"
iostat -dx 1 1 2>/dev/null || echo "Install sysstat for iostat"

echo ""
echo -e "${YELLOW}🔥 Top Processes (CPU)${NC}"
ps -eo pid,ppid,cmd,%cpu,%mem --sort=-%cpu | head

echo ""
echo -e "${GREEN}✔ System Scan Complete${NC}"
