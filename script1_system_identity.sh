#!/bin/bash
# Script 1: System Identity Report
# Author: Shruti | Reg: 24BEY10149 | Course: Open Source Software
# Description: Displays a formatted welcome screen with key system information

# --- Variables ---
STUDENT_NAME="Shruti"
SOFTWARE_CHOICE="VLC Media Player"

# --- System info using command substitution $(command) ---
KERNEL=$(uname -r)                          # Kernel version from uname
USER_NAME=$(whoami)                         # Currently logged-in user
UPTIME=$(uptime -p)                         # Human-readable uptime
DATE=$(date '+%A, %d %B %Y %H:%M')          # Formatted date and time
HOME_DIR=$HOME                               # Home directory of current user

# Detect Linux distribution name from the standard os-release file
# grep finds the line, cut extracts the value, tr removes surrounding quotes
DISTRO=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"' || echo "Unknown Linux")

# --- Display formatted output ---
echo "=================================================="
echo "   Open Source Audit — System Identity Report"
echo "=================================================="
echo "Student    : $STUDENT_NAME"
echo "Software   : $SOFTWARE_CHOICE"
echo "--------------------------------------------------"
echo "Kernel     : $KERNEL"
echo "Distro     : $DISTRO"
echo "User       : $USER_NAME"
echo "Home       : $HOME_DIR"
echo "Uptime     : $UPTIME"
echo "Date/Time  : $DATE"
echo "--------------------------------------------------"
echo "License    : This system runs Linux, licensed under GPL v2."
echo "           : The same license that covers VLC Media Player."
echo "=================================================="
