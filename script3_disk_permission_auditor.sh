#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Abhinav Atul | Course: Open Source Software
# Purpose: Audits key system directories — reports permissions,
#          ownership, and disk usage. Includes a special check
#          for Linux Kernel-specific directories.

# --- List of standard system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/boot" "/proc" "/sys")
# /boot contains the kernel binary and bootloader
# /proc and /sys are virtual filesystems exposed by the kernel

echo "=============================================="
echo "  Linux Kernel — Directory Audit Report"
echo "  Date: $(date '+%d %B %Y %H:%M')"
echo "=============================================="
echo ""
printf "%-20s %-25s %-10s\n" "Directory" "Permissions (type/owner/group)" "Size"
echo "--------------------------------------------------------------"

# --- for loop: iterate over each directory ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # ls -ld gets the long listing of the directory itself (not its contents)
        # awk extracts fields: $1=permissions, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        # du -sh gives human-readable size; 2>/dev/null suppresses permission errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        printf "%-20s %-35s\n" "$DIR" "[ Does not exist on this system ]"
    fi
done

echo ""
echo "=============================================="
echo "  Linux Kernel — Special Directory Check"
echo "=============================================="

# --- Check for kernel-specific directories ---
# These are locations unique to how the Linux kernel lives on the system
KERNEL_DIRS=("/boot" "/lib/modules/$(uname -r)" "/proc/sys" "/sys/kernel")

for KDIR in "${KERNEL_DIRS[@]}"; do
    if [ -d "$KDIR" ]; then
        KPERMS=$(ls -ld "$KDIR" | awk '{print $1, $3, $4}')
        echo "[EXISTS]  $KDIR"
        echo "          Permissions: $KPERMS"
    else
        echo "[MISSING] $KDIR — not found on this system"
    fi
    echo ""
done

# --- Check for the kernel config file if it exists ---
# The running kernel's build config is often stored here
KCONFIG="/boot/config-$(uname -r)"
echo "--- Kernel Config File Check ---"
if [ -f "$KCONFIG" ]; then
    echo "[FOUND] $KCONFIG"
    ls -lh "$KCONFIG" | awk '{print "  Size:", $5, "| Permissions:", $1}'
else
    echo "[NOT FOUND] $KCONFIG — kernel config not stored in /boot"
fi
