#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Abhinav Atul | Course: Open Source Software
# Purpose: Interactively asks the user 3 questions and generates
#          a personalised open-source philosophy statement, saving
#          it to a .txt file.

# --- alias concept demonstration ---
# In a real session, you could run: alias today='date +%d\ %B\ %Y'
# Here we use the date command directly to achieve the same effect
# alias today='date +%d %B %Y'   <-- this is what an alias looks like

echo "========================================"
echo "  Linux Kernel OSS Manifesto Generator"
echo "========================================"
echo ""
echo "Answer three questions to generate your personal"
echo "open-source philosophy statement."
echo ""

# --- Interactive input using read ---
read -p "1. Name one open-source tool you use every day: " TOOL
# read stores the user's typed input into the variable TOOL

read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
# FREEDOM captures the user's personal definition of freedom

read -p "3. Name one thing you would build and share freely: " BUILD
# BUILD stores what the user wants to contribute to the world

# --- Gather context automatically ---
DATE=$(date '+%d %B %Y')       # Current date for the manifesto header
AUTHOR=$(whoami)               # The system username of the author
OUTPUT="manifesto_${AUTHOR}.txt"  # Output filename personalised to the user

# --- String concatenation: build the manifesto paragraph ---
# Each echo >> appends a new line to the output file
# The > operator would overwrite; >> appends — we use > first then >> for the rest

echo "========================================"  > "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO"              >> "$OUTPUT"
echo "  Author : $AUTHOR"                      >> "$OUTPUT"
echo "  Date   : $DATE"                        >> "$OUTPUT"
echo "  Software Audited: Linux Kernel (GPL v2)" >> "$OUTPUT"
echo "========================================"  >> "$OUTPUT"
echo ""                                         >> "$OUTPUT"

# --- Compose the personalised paragraph using all three answers ---
echo "Every day, I rely on $TOOL — a piece of software that someone"    >> "$OUTPUT"
echo "built, shared, and refused to lock away. To me, freedom means"   >> "$OUTPUT"
echo "$FREEDOM. That single word is why the Linux Kernel exists."       >> "$OUTPUT"
echo ""                                                                  >> "$OUTPUT"
echo "Linus Torvalds did not have to share his work. He could have"     >> "$OUTPUT"
echo "kept it proprietary, sold licences, and profited alone."          >> "$OUTPUT"
echo "Instead, he chose to give it away — and in doing so, he gave"     >> "$OUTPUT"
echo "the world a foundation that powers servers, phones, spacecraft,"  >> "$OUTPUT"
echo "and supercomputers."                                              >> "$OUTPUT"
echo ""                                                                  >> "$OUTPUT"
echo "I believe in that same spirit. One day, I want to build"          >> "$OUTPUT"
echo "$BUILD — and when I do, I will share it freely, the way the"     >> "$OUTPUT"
echo "kernel was shared with me. Because open source is not just a"    >> "$OUTPUT"
echo "licence. It is a promise: that knowledge belongs to everyone."   >> "$OUTPUT"
echo ""                                                                  >> "$OUTPUT"
echo "========================================"  >> "$OUTPUT"
echo "  Signed: $AUTHOR | $DATE"                >> "$OUTPUT"
echo "========================================"  >> "$OUTPUT"

# --- Confirm and display the saved manifesto ---
echo ""
echo "[Saved] Your manifesto has been written to: $OUTPUT"
echo ""
echo "--- Your Manifesto ---"
echo ""
cat "$OUTPUT"    # cat prints the full content of the file to the terminal
