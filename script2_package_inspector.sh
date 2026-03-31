#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Shruti | Reg: 24BEY10149 | Course: Open Source Software
# Description: Checks if VLC is installed and prints a philosophy note using a case statement

PACKAGE="vlc"   # The open-source package we are inspecting

echo "=================================================="
echo "   FOSS Package Inspector"
echo "=================================================="
echo "Checking package: $PACKAGE"
echo "--------------------------------------------------"

# --- Check if package is installed ---
# Use command -v to detect which package manager is available on this system
if command -v dpkg &>/dev/null; then
    # Debian/Ubuntu system: dpkg lists installed packages, ^ii means installed
    if dpkg -l $PACKAGE 2>/dev/null | grep -q '^ii'; then
        echo "Status  : $PACKAGE is INSTALLED."
        # Extract version using awk to get the third field from the ii line
        dpkg -l $PACKAGE | grep '^ii' | awk '{print "Version : " $3}'
    else
        echo "Status  : $PACKAGE is NOT installed."
        echo "Install : sudo apt install $PACKAGE"
    fi

elif command -v rpm &>/dev/null; then
    # RPM-based system (Fedora/RHEL/CentOS)
    if rpm -q $PACKAGE &>/dev/null; then
        echo "Status  : $PACKAGE is INSTALLED."
        # rpm -qi gives detailed info; grep filters Version, License, Summary lines
        rpm -qi $PACKAGE | grep -E 'Version|License|Summary'
    else
        echo "Status  : $PACKAGE is NOT installed."
        echo "Install : sudo dnf install $PACKAGE"
    fi

else
    echo "Could not detect a supported package manager (dpkg/rpm)."
fi

echo ""
echo "--- Open Source Philosophy Note ---"

# --- Case statement: match package name to a philosophy message ---
case $PACKAGE in
    vlc)
        echo "VLC: A student project that gave the world free media playback."
        echo "Built by engineering students in Paris. Downloaded 3 billion times."
        echo "Still run by a nonprofit. Still free."
        ;;
    firefox)
        echo "Firefox: A nonprofit browser fighting for an open, user-respecting web."
        ;;
    git)
        echo "Git: The version control tool Linus Torvalds built when BitKeeper failed him."
        ;;
    python3|python)
        echo "Python: A language shaped entirely by community consensus and PEPs."
        ;;
    httpd|apache2)
        echo "Apache: The web server that helped build the open internet since 1995."
        ;;
    mysql)
        echo "MySQL: Open source at the heart of millions of production databases."
        ;;
    *)
        # Default case: catches any package not explicitly listed above
        echo "$PACKAGE: An open-source tool — built openly, shared freely."
        ;;
esac

echo "=================================================="
