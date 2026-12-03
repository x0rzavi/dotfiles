#!/bin/sh
# Keep the laptop awake with the lid closed, and turn WiFi back on if anything blocks it.
# Usage: stay-awake            -> runs until Ctrl+C
#        stay-awake <command>  -> runs until the command exits

trap 'trap - EXIT INT TERM; kill 0' EXIT INT TERM

# rfkill type 1 = wlan; "soft 1" means it was soft-blocked
rfkill event | while read -r line; do
  case "$line" in
  *"type 1 "*"soft 1"*)
    rfkill unblock wlan
    nmcli radio wifi on
    ;;
  esac
done &

[ $# -eq 0 ] && set -- sleep infinity
systemd-inhibit --what=sleep:idle:handle-lid-switch --why="Manually blocked" --mode=block -- "$@"
