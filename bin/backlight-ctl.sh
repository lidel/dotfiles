#!/bin/bash
# brightnessctl [inc|dec|get|set] controls for Intel laptop displays
# includes: http://github.com/lidel/dotfiles/

DEVICE=intel_backlight

die() {
    echo "$(basename "$0"): $1" >&2
    # also show it when started from a keyboard shortcut
    notify-send 'Brightness' "$1" -t 2000 2>/dev/null
    exit 1
}

ctl() { brightnessctl -q -d "$DEVICE" "$@" || die "failed to set brightness"; }
get() { brightnessctl -m -d "$DEVICE" | cut -d, -f4 | tr -d '%'; }
osd() { notify-send 'Brightness' -t 500 -i xfpm-brightness-lcd -h "int:value:$(get)"; }

case $1 in
    inc|dec|get|set|osd) ;;
    *)
        echo "Usage: $(basename "$0") [inc|dec|get|set]"
        exit 1 ;;
esac

[ -e "/sys/class/backlight/$DEVICE" ] || die "no $DEVICE device on this machine"
command -v brightnessctl >/dev/null || die "brightnessctl is not installed"

case $1 in
    inc) ctl set 10%+; osd ;;
    dec) ctl -n50 set 10%-; osd ;;   # -n50 stops the screen going black
    get) get ;;
    set)
        [[ $2 =~ ^[0-9]+$ ]] || die "set needs a number from 0 to 100"
        ctl set "$2%"; osd ;;
    osd) osd ;;
esac
