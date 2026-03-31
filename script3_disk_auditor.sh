#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Shruti | Reg: 24BEY10149 | Course: Open Source Software
# Description: Audits permissions and disk usage for key system directories,
#              then checks VLC's specific installation footprint

# --- Array of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib")

echo "============================================"
echo "        Directory Audit Report"
echo "============================================"

# --- For loop: iterate over every directory in the array ---
for DIR in "${DIRS[@]}"; do
    # Check if the directory exists using the -d test flag
    if [ -d "$DIR" ]; then
        # Extract permissions field (column 1) using awk
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        # Extract owner (column 3) and group (column 4)
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')
        # Get disk usage; 2>/dev/null suppresses permission denied errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        echo "Directory   : $DIR"
        echo "Permissions : $PERMS"
        echo "Owner/Group : $OWNER / $GROUP"
        # ${SIZE:-unknown} provides fallback if du returned nothing
        echo "Size        : ${SIZE:-unknown}"
        echo "--------------------------------------------"
    else
        echo "$DIR does not exist on this system."
        echo "--------------------------------------------"
    fi
done

# --- VLC-specific footprint check ---
echo ""
echo "============================================"
echo "   VLC Media Player — Linux Footprint"
echo "============================================"

# Check where VLC binary is installed
VLC_BIN=$(which vlc 2>/dev/null)
if [ -n "$VLC_BIN" ]; then
    echo "VLC binary  : $VLC_BIN"
    ls -la "$VLC_BIN"
else
    echo "VLC binary not found in PATH."
    echo "(Install with: sudo apt install vlc)"
fi

echo "--------------------------------------------"

# Check VLC's plugin directory (codecs live here as .so files)
VLC_PLUGINS="/usr/lib/vlc/plugins"
if [ -d "$VLC_PLUGINS" ]; then
    PLUGIN_COUNT=$(ls "$VLC_PLUGINS" 2>/dev/null | wc -l)
    echo "Plugin dir  : $VLC_PLUGINS"
    ls -ld "$VLC_PLUGINS"
    echo "Subdirectories in plugin dir: $PLUGIN_COUNT"
else
    echo "VLC plugin directory not found at $VLC_PLUGINS"
fi

echo "--------------------------------------------"

# Check user-specific VLC config in home directory
VLC_CONFIG="$HOME/.config/vlc"
if [ -d "$VLC_CONFIG" ]; then
    echo "User config : $VLC_CONFIG"
    ls -ld "$VLC_CONFIG"
else
    echo "No user config at $VLC_CONFIG"
    echo "(Normal if VLC has not been launched yet.)"
fi

echo "============================================"
