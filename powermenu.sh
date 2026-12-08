#!/usr/bin/env sh
# Power menu for rofi. A single key (l/e/u/r/s) fires its action directly:
# rofi binds each key to a custom keybinding and exits with code 10..14.
# Arrow keys and Enter also work.
#
# Every action is overridable through the environment:
#   POWERMENU_LOCK      default: loginctl lock-session
#   POWERMENU_LOGOUT    default: loginctl terminate-session "$XDG_SESSION_ID"
#   POWERMENU_SUSPEND   default: systemctl suspend
#   POWERMENU_REBOOT    default: systemctl reboot
#   POWERMENU_SHUTDOWN  default: systemctl poweroff
#   POWERMENU_BEFORE_EXIT  runs before logout, reboot and shutdown (default: nothing)

: "${POWERMENU_LOCK:=loginctl lock-session}"
: "${POWERMENU_LOGOUT:=loginctl terminate-session \"\$XDG_SESSION_ID\"}"
: "${POWERMENU_SUSPEND:=systemctl suspend}"
: "${POWERMENU_REBOOT:=systemctl reboot}"
: "${POWERMENU_SHUTDOWN:=systemctl poweroff}"
: "${POWERMENU_BEFORE_EXIT:=}"

before_exit() { [ -n "$POWERMENU_BEFORE_EXIT" ] && eval "$POWERMENU_BEFORE_EXIT"; }

act() {
    case "$1" in
        lock)     eval "$POWERMENU_LOCK" ;;
        logout)   before_exit; eval "$POWERMENU_LOGOUT" ;;
        suspend)  eval "$POWERMENU_SUSPEND" ;;
        reboot)   before_exit; eval "$POWERMENU_REBOOT" ;;
        shutdown) before_exit; eval "$POWERMENU_SHUTDOWN" ;;
    esac
}

# Pango markup bolds the mnemonic; non-breaking spaces (&#160;) keep the icon
# gap, which pango would otherwise collapse. Icons need a Nerd Font.
chosen=$(printf '%s\n' \
    "󰌾&#160;&#160;&#160;&#160;(<b>l</b>) Lock" \
    "󰍃&#160;&#160;&#160;&#160;(<b>e</b>) Logout" \
    "󰒲&#160;&#160;&#160;&#160;s(<b>u</b>)spend" \
    "󰜉&#160;&#160;&#160;&#160;(<b>r</b>) Reboot" \
    "󰐥&#160;&#160;&#160;&#160;(<b>s</b>) Shutdown" \
    | rofi -dmenu -i -markup-rows -p 'Power' -l 5 \
        -kb-custom-1 'l' -kb-custom-2 'e' -kb-custom-3 'u' -kb-custom-4 'r' -kb-custom-5 's')
code=$?

case "$code" in
    10) act lock ;;
    11) act logout ;;
    12) act suspend ;;
    13) act reboot ;;
    14) act shutdown ;;
    0)
        case "$chosen" in
            *Lock)     act lock ;;
            *Logout)   act logout ;;
            *spend)    act suspend ;;
            *Reboot)   act reboot ;;
            *Shutdown) act shutdown ;;
        esac ;;
esac
