#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Shruti | Reg: 24BEY10149 | Course: Open Source Software
# Description: Asks three questions interactively and generates a personalised
# open-source philosophy statement saved to a .txt file

# --- Note on aliases ---
# An alias is a shortcut name that maps to a longer command.
# Example: alias ll='ls -la'  makes ll behave like ls -la
# Example: alias cls='clear'  makes cls clear the terminal
# Aliases are usually defined in ~/.bashrc so they persist across sessions.
# To see all current aliases, type: alias
# To remove an alias: unalias ll

# --- Introduction ---
echo "=================================================="
echo "    Open Source Manifesto Generator"
echo "=================================================="
echo "Answer three questions to generate your manifesto."
echo ""

# --- Interactive input using the read command ---
# -p flag displays a prompt string before reading input
read -p "1. Name one open-source tool you use every day : " TOOL
read -p "2. In one word, what does 'freedom' mean to you: " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# --- Get current date and username using command substitution ---
DATE=$(date '+%d %B %Y')
USERNAME=$(whoami)

# --- Build output filename by concatenating strings and variables ---
OUTPUT="manifesto_${USERNAME}.txt"

echo ""
echo "Generating your manifesto..."

# --- Write manifesto to file ---
# > creates/overwrites the file with the first line
echo "====================================" > "$OUTPUT"
echo "   OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "====================================" >> "$OUTPUT"
echo "Author    : $USERNAME" >> "$OUTPUT"
echo "Date      : $DATE" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# >> appends each subsequent line to the file without overwriting
echo "I believe in a world where knowledge and tools are shared freely." >> "$OUTPUT"
echo "Every day, I use $TOOL — a piece of software built by people" >> "$OUTPUT"
echo "who chose transparency over secrecy and community over profit." >> "$OUTPUT"
echo "Knowing that I can read its source code, modify it, and share it" >> "$OUTPUT"
echo "is not just a technical privilege — it is a form of trust." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "To me, freedom means $FREEDOM. In the spirit of open source," >> "$OUTPUT"
echo "freedom is not only about cost — it is about the right to understand," >> "$OUTPUT"
echo "modify, and redistribute the tools that shape our world." >> "$OUTPUT"
echo "Without that freedom, we are merely tenants in a system we do not own." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "One day, I will build $BUILD and release it to the world" >> "$OUTPUT"
echo "under an open license, so that others may learn from it, improve it," >> "$OUTPUT"
echo "and build upon it — just as I have built upon the work of those" >> "$OUTPUT"
echo "who came before me. That is how knowledge grows." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "This is the open source way." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "-- $USERNAME, $DATE" >> "$OUTPUT"
echo "====================================" >> "$OUTPUT"

# --- Confirm and display the saved manifesto ---
echo ""
echo "Manifesto saved to: $OUTPUT"
echo "=================================================="
echo ""
# cat displays the full contents of the output file
cat "$OUTPUT"
