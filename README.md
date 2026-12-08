# rofi-onedark-rose

A [rofi](https://github.com/davatorium/rofi) theme: OneDark background and text, rose highlight, blue input bar.

![screenshot](screenshot.png)

Requires rofi 1.7 or later and the Roboto font. The power menu icons need a [Nerd Font](https://www.nerdfonts.com/).

## Theme

```sh
mkdir -p ~/.local/share/rofi/themes
cp rofi-onedark-rose.rasi ~/.local/share/rofi/themes/
```

Then add to `~/.config/rofi/config.rasi`:

```rasi
@theme "rofi-onedark-rose"
```

## Power menu

![power menu](powermenu.png)

`powermenu.sh` shows Lock, Logout, Suspend, Reboot and Shutdown. A single key fires its action: `l`, `e`, `u`, `r`, `s`.

The defaults use `loginctl` and `systemctl`. Override any action through the environment:

| Variable                | Default                                        |
| ----------------------- | ---------------------------------------------- |
| `POWERMENU_LOCK`        | `loginctl lock-session`                        |
| `POWERMENU_LOGOUT`      | `loginctl terminate-session "$XDG_SESSION_ID"` |
| `POWERMENU_SUSPEND`     | `systemctl suspend`                            |
| `POWERMENU_REBOOT`      | `systemctl reboot`                             |
| `POWERMENU_SHUTDOWN`    | `systemctl poweroff`                           |
| `POWERMENU_BEFORE_EXIT` | runs before logout, reboot and shutdown        |

Example for niri, with swaylock:

```sh
POWERMENU_LOCK=swaylock POWERMENU_LOGOUT='niri msg action quit --skip-confirmation' powermenu.sh
```

## License

MIT.
