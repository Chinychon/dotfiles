#!/usr/bin/env zsh

CONFIG_FILE="$HOME/.config/polybar/config.ini"
GAPS_TOP_WITH_POLYBAR=40
GAPS_TOP_WITHOUT_POLYBAR=0

# Get first available bar name
get_bar_name() {
  if [[ -f "$CONFIG_FILE" ]]; then
    local bar_name=$(grep "^\[bar/" "$CONFIG_FILE" | head -1 | sed 's/^\[bar\///;s/\]$//')
    echo "${bar_name:-polybar}"
  else
    echo "polybar"
  fi
}

BAR_NAME=$(get_bar_name)

if pgrep -x polybar >/dev/null; then
    # Polybar is running - stop it and expand windows (gaps to 37)
    pkill polybar
    i3-msg "gaps top current set $GAPS_TOP_WITHOUT_POLYBAR"
    notify-send "Polybar" "Hidden" -t 1000
else
    # Polybar is not running - start it and shrink windows (gaps to 10)
    killall polybar 2>/dev/null
    while pgrep -x polybar >/dev/null; do sleep 0.1; done
    
    # Set smaller gaps first, then start polybar
    i3-msg "gaps top current set $GAPS_TOP_WITH_POLYBAR"
    
    for m in $(xrandr --query | grep " connected" | cut -d" " -f1); do
        MONITOR=$m polybar "$BAR_NAME" &
    done
    
    notify-send "Polybar" "Shown" -t 1000
fi
