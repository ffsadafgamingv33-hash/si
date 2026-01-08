#!/bin/bash

# ========= PRO ANIMATED SYSTEM FETCH =========
# 100% SAFE | NO INTERNET | NO MALWARE
# ===========================================

# Colors
RED="\e[31m"
GREEN="\e[32m"
CYAN="\e[36m"
YELLOW="\e[33m"
NC="\e[0m"

clear

# Typing effect
type() {
  for ((i=0; i<${#1}; i++)); do
    printf "%s" "${1:$i:1}"
    sleep 0.01
  done
  echo
}

# Spinner
spinner() {
  chars="|/-\\"
  for i in {1..20}; do
    for ((j=0; j<${#chars}; j++)); do
      printf "\r${CYAN}Scanning ${chars:$j:1}${NC}"
      sleep 0.05
    done
  done
  printf "\r               \r"
}

# Loading bar
bar() {
  printf "${CYAN}["
  for i in {1..30}; do
    printf "█"
    sleep 0.02
  done
  printf "]${NC}\n"
}

# Logo
echo -e "${CYAN}"
type "███████╗ █████╗ ███████╗███████╗"
type "██╔════╝██╔══██╗██╔════╝██╔════╝"
type "█████╗  ███████║███████╗█████╗  "
type "██╔══╝  ██╔══██║╚════██║██╔══╝  "
type "██║     ██║  ██║███████║███████╗"
type "╚═╝     ╚═╝  ╚═╝╚══════╝╚══════╝"
echo -e "${NC}"

spinner
bar

type "${GREEN}User:${NC} $(whoami)"
type "${GREEN}Host:${NC} $(hostname)"
type "${GREEN}OS:${NC} $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')"
type "${GREEN}Kernel:${NC} $(uname -r)"
type "${GREEN}Uptime:${NC} $(uptime -p)"
type "${GREEN}Arch:${NC} $(uname -m)"

echo
type "${YELLOW}CPU Info"
lscpu | grep -E "Model name|CPU\(s\)|Thread|Core|MHz"

echo
type "${YELLOW}Memory"
free -h

echo
type "${YELLOW}Swap"
swapon --show || echo "None"

echo
type "${YELLOW}Disk"
df -h --total

echo
type "${YELLOW}Inodes"
df -i

echo
type "${YELLOW}Mounts"
lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINT

echo
type "${YELLOW}Network"
ip -br a

echo
type "${YELLOW}Temperature"
if command -v sensors >/dev/null; then
  sensors
else
  echo "lm-sensors not installed"
fi

echo
type "${YELLOW}Top Processes"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 10

echo
type "${GREEN}✔ Pro Animated Scan Complete"
