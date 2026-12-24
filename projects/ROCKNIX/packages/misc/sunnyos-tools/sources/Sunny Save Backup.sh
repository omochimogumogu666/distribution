#!/bin/bash
# SunnyOS: back up save data (savestates + SRAM saves) into a dated
# folder under /storage/roms/backup/sunnyos/. Thin Tools-module wrapper
# around /usr/bin/sunnyos-save-backup; see that script for what is
# copied and the rotation policy.

. /etc/profile

set_kill set "sunnyos-save-backup"

echo "=== Sunny Save Backup ==="
/usr/bin/sunnyos-save-backup
echo ""
echo "Done. Press any key / wait to return."
sleep 5
