#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Abhinav Atul | Course: Open Source Software
# Purpose: Checks if the Linux kernel package is installed, shows
#          version/license info, and prints philosophy notes using
#          a case statement for several FOSS packages.

# --- Detect package manager and set kernel package name ---
if command -v dpkg &>/dev/null; then
    # Debian/Ubuntu-based system — kernel package is linux-image
    PKG_MANAGER="dpkg"
    PACKAGE="linux-image-$(uname -r)"
elif command -v rpm &>/dev/null; then
    # Red Hat/Fedora/CentOS-based system — kernel package is kernel
    PKG_MANAGER="rpm"
    PACKAGE="kernel"
else
    echo "Could not detect a supported package manager (dpkg or rpm)."
    exit 1
fi

echo "========================================"
echo "  FOSS Package Inspector"
echo "  Package Manager: $PKG_MANAGER"
echo "========================================"
echo ""

# --- Check if the kernel package is installed using if-then-else ---
if [ "$PKG_MANAGER" = "dpkg" ]; then
    # For Debian/Ubuntu: use dpkg -l and grep for the package name
    if dpkg -l | grep -q "linux-image"; then
        echo "[INSTALLED] Linux Kernel package detected."
        echo ""
        echo "--- Installed Kernel Versions ---"
        dpkg -l | grep "linux-image" | awk '{print $2, $3}'
        # awk extracts package name and version columns from dpkg output
    else
        echo "[NOT FOUND] No linux-image package found via dpkg."
    fi
else
    # For RPM-based systems: use rpm -q to query package
    if rpm -q $PACKAGE &>/dev/null; then
        echo "[INSTALLED] $PACKAGE is installed."
        echo ""
        echo "--- Package Details ---"
        rpm -qi $PACKAGE | grep -E 'Version|License|Summary|Architecture'
        # grep with -E filters only the relevant metadata fields
    else
        echo "[NOT FOUND] $PACKAGE is NOT installed via rpm."
    fi
fi

echo ""
echo "--- Currently Running Kernel ---"
echo "Version : $(uname -r)"
echo "Architecture : $(uname -m)"  # Shows CPU architecture (e.g. x86_64)

echo ""
echo "========================================"
echo "  FOSS Philosophy Notes"
echo "========================================"

# --- case statement: prints a philosophy note for common FOSS packages ---
# The variable SOFTWARE holds the name of a known FOSS tool
for SOFTWARE in "linux-kernel" "httpd" "mysql" "firefox" "git"; do
    case $SOFTWARE in
        linux-kernel)
            echo "Linux Kernel : The foundation of all open computing — born"
            echo "               from a student's frustration, now runs the world."
            ;;
        httpd)
            echo "Apache HTTPD : The open web server that proved community"
            echo "               development beats corporate control."
            ;;
        mysql)
            echo "MySQL        : GPL at its core, yet powers billion-dollar"
            echo "               companies — the dual-license dilemma personified."
            ;;
        firefox)
            echo "Firefox      : A nonprofit's fight to keep the browser free,"
            echo "               open, and free from surveillance capitalism."
            ;;
        git)
            echo "Git          : When Linus's proprietary VCS failed him, he built"
            echo "               a better one in two weeks and gave it away."
            ;;
        *)
            echo "$SOFTWARE : An open-source tool worth auditing."
            ;;
    esac
done
