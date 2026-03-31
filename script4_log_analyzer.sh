#!/bin/bash
# Script 4: Log File Analyzer
# Author: Shruti | Reg: 24BEY10149 | Course: Open Source Software
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error
# $1 is the first command-line argument: path to the log file
LOGFILE=$1

# $2 is the optional second argument: keyword to search for
# ${2:-"error"} means: use $2 if given, otherwise default to "error"
KEYWORD=${2:-"error"}

COUNT=0   # Counter variable initialised to zero

# --- Validate that a file path was provided ---
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Validate that the file exists (-f checks for regular file) ---
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File \"$LOGFILE\" not found or is not a regular file."
    echo "Try one of these common log files:"
    echo "  /var/log/syslog       (Debian/Ubuntu)"
    echo "  /var/log/messages     (Fedora/RHEL)"
    echo "  /var/log/kern.log     (kernel messages)"
    exit 1
fi

# --- Check if file is empty using -s (true if file has size > 0) ---
if [ ! -s "$LOGFILE" ]; then
    echo "Warning: File $LOGFILE exists but is empty."
    echo "Try a different log file or generate some activity first."
    exit 0
fi

echo "=================================================="
echo "   Log File Analyzer"
echo "=================================================="
echo "File    : $LOGFILE"
echo "Keyword : $KEYWORD"
echo "--------------------------------------------------"

# --- While-read loop: process the file one line at a time ---
# IFS= prevents leading/trailing whitespace from being stripped
# -r prevents backslash escape processing
while IFS= read -r LINE; do
    # If the current line matches the keyword (case-insensitive with -i flag)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        # Increment counter using arithmetic expansion $((...))
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"   # Redirect file contents into the while loop

# --- Print summary ---
echo "Keyword '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""

# --- Print the last 5 matching lines using grep + tail ---
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)
if [ -n "$MATCHES" ]; then
    echo "Last 5 matching lines:"
    echo "--------------------------------------------------"
    echo "$MATCHES"
else
    echo "No lines matched keyword: $KEYWORD"
fi

echo "=================================================="
