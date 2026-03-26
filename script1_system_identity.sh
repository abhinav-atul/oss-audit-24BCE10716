#!/bin/bash
# Script 1: System Identity Report
# Author: Abhinav Atul | Course: Open Source Software
# Purpose: Displays a welcome screen with full system identity info
#          for the Linux Kernel OSS Audit project.

# --- Variables ---
STUDENT_NAME="Abhinav Atul"       # Your name
SOFTWARE_CHOICE="Linux Kernel"    # Chosen open-source software

# --- Gather system info using command substitution ---
KERNEL=$(uname -r)                          # Kernel version
USER_NAME=$(whoami)                         # Currently logged-in user
HOME_DIR=$HOME                              # Home directory of current user
UPTIME=$(uptime -p)                         # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y %H:%M') # Current date and time
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')
# Reads the distro's display name from the standard os-release file

# --- Display the welcome screen ---
echo "========================================================"
echo "          Open Source Audit — $STUDENT_NAME"
echo "          Software Under Audit: $SOFTWARE_CHOICE"
echo "========================================================"
echo ""
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  User         : $USER_NAME"
echo "  Home         : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date/Time    : $CURRENT_DATE"
echo ""
echo "========================================================"
echo "  License: The Linux Kernel is licensed under the"
echo "  GNU General Public License version 2 (GPL v2)."
echo "  This means anyone can run, study, modify, and"
echo "  redistribute the kernel — but modified versions"
echo "  must also remain open source under GPL v2."
echo "========================================================"
