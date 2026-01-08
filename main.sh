#!/bin/bash

# ===== ANSI COLORS =====
RED="\033[31m"
GREEN="\033[32m"
CYAN="\033[36m"
YELLOW="\033[33m"
NC="\033[0m"

clear

# Typing animation
type() {
  text="$1"
  for ((i=0;i<${#text};i++)); do
    printf "%s" "${text:$i:1}"
    sleep 0.01
  done
  echo
}

# Spinner animation
spinner() {
  chars="|/-\\"
  for i in {1..25}; do
    for ((j=0;j<${#chars};j++)); do
      printf "\r${CYAN}Scanning ${chars:$j:1}${NC}"
      sleep 0.05
    done
  done
  printf "\r                \r"
}

# Loading bar
bar() {
  printf "${CYAN}["
  for i in {1..25}; do
    printf "█"
    sleep 0.03
  done
  printf "]${NC}\n"
}

# ASCII logo
type "${CYAN}███████╗ █████╗ ███████╗███████╗"
type "██╔════╝██╔══██╗██╔════╝██╔════╝"
type "█████╗  ███████║███████╗█████╗  "
type "██╔══╝  ██╔══██║╚════██║██╔══╝  "
type "██║     ██║  ██║███████║███████╗"
type "╚═╝     ╚═╝  ╚═╝╚══════╝╚══════╝${NC}"

spinner
bar

type "${GREEN}User:${NC} $(whoami)"
type "${GREEN}Host:${NC} $(hostname)"
type "${GREEN}OS:${NC} $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')"
type "${GREEN}Kernel:${NC} $(uname -r)"
type "${GREEN}Uptime:${NC} $(uptime -p)"
type "${GREEN}Arch:${NC} $(uname -m)"

echo
type "${YELLOW}CPU Info${NC}"
lscpu | grep -E "Model name|CPU\(s\)|Thread|Core|MHz"

echo
type "${YELLOW}Memory${NC}"
free -h

echo
type "${YELLOW}Swap${NC}"
swapon --show || echo "None"

echo
type "${YELLOW}Disk${NC}"
df -h --total

echo
type "${YELLOW}Inodes${NC}"
df -i

echo
type "${YELLOW}Mounts${NC}"
lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINT

echo
type "${YELLOW}Network${NC}"
ip -br a

echo
type "${YELLOW}Temperature${NC}"
command -v sensors >/dev/null && sensors || echo "lm-sensors not installed"

echo
type "${YELLOW}Top Processes${NC}"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 10

echo
type "${GREEN}✔ Animated system scan complete${NC}"
