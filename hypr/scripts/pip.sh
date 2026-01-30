#!/bin/bash

# --- GET CURRENT INFO ---
ACTIVE_WINDOW=$(hyprctl activewindow -j)

if [ -z "$ACTIVE_WINDOW" ]; then exit; fi

WIN_ADDR=$(echo "$ACTIVE_WINDOW" | jq -r '.address')
WIN_PID=$(echo "$ACTIVE_WINDOW" | jq -r '.pid')
IS_FLOATING=$(echo "$ACTIVE_WINDOW" | jq -r '.floating')

STATE_FILE="/tmp/hypr_pip_${WIN_ADDR}.json"

# --- STALE FILE CHECK (PID Fix) ---
if [ -f "$STATE_FILE" ]; then
    SAVED_PID=$(jq -r '.pid' "$STATE_FILE")
    
    if [ "$WIN_PID" != "$SAVED_PID" ]; then
        rm "$STATE_FILE"
    fi
fi

# --- MAIN LOGIC ---

if [ -f "$STATE_FILE" ]; then
    # --- RESTORE MODE ---

    SAVED_FLOATING=$(jq -r '.floating' "$STATE_FILE")
    SAVED_W=$(jq -r '.w' "$STATE_FILE")
    SAVED_H=$(jq -r '.h' "$STATE_FILE")
    SAVED_X=$(jq -r '.x' "$STATE_FILE")
    SAVED_Y=$(jq -r '.y' "$STATE_FILE")

    # 1. Unpin
    hyprctl dispatch pin

    # 2. Restore State
    if [ "$SAVED_FLOATING" == "false" ]; then
        hyprctl dispatch togglefloating
    else
        hyprctl dispatch resizeactive exact "$SAVED_W" "$SAVED_H"
        hyprctl dispatch moveactive exact "$SAVED_X" "$SAVED_Y"
    fi

    # 3. Restore Border Size
    # Read your system default border size from config
    DEFAULT_BORDER=$(hyprctl getoption general:border_size | jq -r '.int')
    
    # If it fails to read, default to 1 or 2
    if [ -z "$DEFAULT_BORDER" ] || [ "$DEFAULT_BORDER" == "null" ]; then
        DEFAULT_BORDER=1
    fi

    hyprctl dispatch setprop address:"$WIN_ADDR" border_size "$DEFAULT_BORDER"

    # 4. Delete the state file
    rm "$STATE_FILE"

else
    # --- PIP MODE ---

    # 1. Save current state
    echo "$ACTIVE_WINDOW" | jq '{address: .address, pid: .pid, floating: .floating, x: .at[0], y: .at[1], w: .size[0], h: .size[1]}' > "$STATE_FILE"

    # 2. Float the window if needed
    if [ "$IS_FLOATING" == "false" ]; then
        hyprctl dispatch togglefloating
        sleep 0.1
    fi

    # 3. Calculate PIP Dimensions
    MONITOR=$(hyprctl monitors -j | jq -r '.[] | select(.focused==true)')
    MW=$(echo "$MONITOR" | jq '.width')
    MH=$(echo "$MONITOR" | jq '.height')

    GAPS_STR=$(hyprctl getoption general:gaps_out | awk '{print $3}')

    PIP_W=$((MW / 4))
    PIP_H=$((MH / 4))
    PIP_X=$GAPS_STR
    PIP_Y=$((MH - PIP_H - $GAPS_STR))

    # 4. Apply PIP settings
    hyprctl dispatch resizeactive exact "$PIP_W" "$PIP_H"
    hyprctl dispatch moveactive exact "$PIP_X" "$PIP_Y"
    
    # 5. Remove Borders using correct syntax
    hyprctl dispatch setprop address:"$WIN_ADDR" border_size 0

    # 6. Pin
    hyprctl dispatch pin
fi