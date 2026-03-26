#!/bin/bash
# Script 4: Log File Analyzer
# Author: Abhinav Atul | Course: Open Source Software
# Purpose: Reads a log file line by line, counts lines containing
#          a keyword, prints matching lines, and handles edge cases.
# Usage:   ./script4_log_analyzer.sh /var/log/kern.log [KEYWORD]
#          Default keyword is 'error' if none is provided.

# --- Command-line arguments ---
LOGFILE=$1                   # First argument: path to the log file
KEYWORD=${2:-"error"}        # Second argument: keyword to search (default: error)

# --- Counters ---
COUNT=0        # Tracks how many lines match the keyword
LINE_NUM=0     # Tracks total lines read

# --- Validate that a log file path was provided ---
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/kern.log error"
    exit 1
fi

# --- do-while style retry: if the file doesn't exist, offer fallback ---
ATTEMPTS=0
MAX_ATTEMPTS=3  # Maximum number of fallback attempts

while [ ! -f "$LOGFILE" ]; do
    ATTEMPTS=$((ATTEMPTS + 1))
    echo "[Attempt $ATTEMPTS] File not found: $LOGFILE"

    # Suggest an alternative kernel log file
    if [ $ATTEMPTS -eq 1 ]; then
        LOGFILE="/var/log/kern.log"
        echo "  Retrying with fallback: $LOGFILE"
    elif [ $ATTEMPTS -eq 2 ]; then
        LOGFILE="/var/log/syslog"
        echo "  Retrying with fallback: $LOGFILE"
    else
        # After max attempts, exit gracefully
        echo "Could not find a valid log file after $MAX_ATTEMPTS attempts."
        echo "Please provide a valid log file path as the first argument."
        exit 1
    fi
done

# --- Check if the file is empty ---
if [ ! -s "$LOGFILE" ]; then
    echo "Warning: $LOGFILE exists but is empty. Nothing to analyze."
    exit 0
fi

echo "========================================"
echo "  Linux Kernel Log File Analyzer"
echo "========================================"
echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo "  Date     : $(date '+%d %B %Y %H:%M')"
echo "========================================"
echo ""

# --- Store matching lines in a temp file for later display ---
TMPFILE=$(mktemp)   # Creates a temporary file safely

# --- while-read loop: reads the log file line by line ---
while IFS= read -r LINE; do
    LINE_NUM=$((LINE_NUM + 1))   # Increment total line counter

    # if-then: check if current line contains the keyword (case-insensitive)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))          # Increment match counter
        echo "$LINE" >> "$TMPFILE"    # Append matching line to temp file
    fi
done < "$LOGFILE"

# --- Print summary ---
echo "  Total lines read    : $LINE_NUM"
echo "  Lines matching '$KEYWORD' : $COUNT"
echo ""

# --- Print last 5 matching lines using tail on the temp file ---
if [ $COUNT -gt 0 ]; then
    echo "--- Last 5 Matching Lines ---"
    tail -n 5 "$TMPFILE"   # tail -n 5 prints the final 5 lines
else
    echo "No lines containing '$KEYWORD' were found in $LOGFILE."
fi

# --- Clean up temporary file ---
rm -f "$TMPFILE"   # Remove temp file after use

echo ""
echo "========================================"
echo "  Analysis complete."
echo "========================================"
