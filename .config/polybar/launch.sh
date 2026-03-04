#!/usr/bin/env bash
# =============================================================
# ░█▀█░█▀█░█░░░█░█░█▀▄░█▀█░█▀▄
# ░█▀▀░█░█░█░░░░█░░█▀▄░█▀█░█▀▄
# ░▀░░░▀▀▀░▀▀▀░░▀░░▀▀░░▀░▀░▀░▀
# Author: FlickGMD 
# Repo: https://github.com/FlickGMD/AutoBSPWM
# Date: 2025-06-22 16:06:10
# =============================================================

killall -q polybar

{ while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done } 

# Launch bars on all monitors
for m in $(bspc query -M --names); do
    export MONITOR=$m
    
    # EVERY monitor gets the workspaces bar (from workspace.ini)
    polybar primary -c ~/.config/polybar/workspace.ini &
    
    # ONLY the primary monitor (HDMI-0) gets the full status bar
    if [ "$m" == "HDMI-0" ]; then
        polybar log -c ~/.config/polybar/current.ini &
        polybar ethernet_status -c ~/.config/polybar/current.ini &
        polybar vpn_status -c ~/.config/polybar/current.ini & 
        polybar updates -c ~/.config/polybar/current.ini &
        polybar date -c ~/.config/polybar/current.ini &
        polybar target_to_hack -c ~/.config/polybar/current.ini &
        # This 'primary' is the power menu from current.ini
        polybar primary -c ~/.config/polybar/current.ini &
        
        sleep 0.5
        polybar principal_bar -c ~/.config/polybar/current.ini &  
    fi
done
