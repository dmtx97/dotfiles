#!/usr/bin/env bash
set -o pipefail

fail() {
    printf 'Screenshot: %s\n' "$*" >&2
    exit 1
}

window_rects() {
    swaymsg -r -t get_tree | jq -r --arg flag "$1" '
        recurse(.nodes[]?, .floating_nodes[]?)
        | select(.pid != null and .[$flag])
        | .rect | select(.width > 0 and .height > 0)
        | "\(.x),\(.y) \(.width)x\(.height)"
    '
}

choice=$(printf '%s\n' Fullscreen 'Focused window' 'Select window' 'Select output' Region |
    fuzzel --dmenu --only-match --no-sort --lines=5 --prompt='Screenshot: ') || exit 0

geometry=
case "$choice" in
    Fullscreen) ;;
    'Focused window')
        geometry=$(window_rects focused) || fail 'Could not query the focused window.'
        [[ -n $geometry ]] || fail 'No window is focused.' ;;
    'Select window')
        candidates=$(window_rects visible) || fail 'Could not query visible windows.'
        [[ -n $candidates ]] || fail 'No visible windows.'
        geometry=$(slurp -r <<< "$candidates") || exit 0 ;;
    'Select output') geometry=$(slurp -or </dev/null) || exit 0 ;;
    Region) geometry=$(slurp </dev/null) || exit 0 ;;
    *) exit 0 ;;
esac
[[ $choice == Fullscreen || -n $geometry ]] || exit 0

pictures=$(xdg-user-dir PICTURES 2>/dev/null)
dir="${pictures:-$HOME/Pictures}/Screenshots"
mkdir -p -- "$dir" || fail "Could not create $dir."
file="$dir/$(date +'%Y-%m-%d_%Hh%Mm%Ss_%N')_screenshot.png"

args=()
[[ -z $geometry ]] || args=(-g "$geometry")
if ! grim "${args[@]}" "$file"; then
    rm -f -- "$file"
    fail 'grim could not take the screenshot.'
fi

wl-copy --type image/png < "$file" || printf 'Saved %s, but clipboard copy failed.\n' "$file" >&2
feh "$file" &
