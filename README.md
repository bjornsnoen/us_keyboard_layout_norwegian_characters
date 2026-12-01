# US keyboard layout with Norwegian characters

This is a keyboard layout for using a US keyboard layout, and still have a way to enter ÆØÅ without switching back to a Norwegian keyboard layout.

## Install

### Hyprland (Lua config)

```sh
make install
make reapply
```

`install` copies the layout to `/etc/xkb/symbols/no_custom` using sudo.
`reapply` switches to `us` and back to force Hyprland to rebuild the keymap.
After editing the layout, run both commands again.

For persistence, set `input.kb_layout = 'no_custom'` in your Hyprland Lua config.

### macOS

```sh
make install-mac
```

This copies `US Norwegian.keylayout` to `~/Library/Keyboard Layouts/`.
Log out and back in, then go to System Settings → Keyboard → Text Input → Edit → `+`,
pick "US Norwegian" under "Others", and remove the stock "U.S."/"ABC" layout if you like.
On macOS, either Option key acts as AltGr.

#### Karabiner-Elements

`karabiner/karabiner.json` holds the remaps that go with the layout
(`brew install --cask karabiner-elements`, then `make install-karabiner`):

- Right Cmd → right Option (AltGr)
- Caps Lock → Control in kitty, Command everywhere else
- Swap left Option/Cmd on the external Multix87 VIA keyboard
- Pause → lock screen
- PrtSc → area screenshot to clipboard, Shift for full screen, add Cmd to save to file

Karabiner picks up the copied file immediately. Changes made in the Karabiner
GUI go to `~/.config/karabiner/karabiner.json`; copy it back here to keep them.

### X11

On Ubuntu:
```
$ sudo cp no_custom /usr/share/X11/xkb/symbols/
$ setxkbmap no_custom
```

Other distros might use the above path, or `/etc/X11/symbols`.

This will reset it back to your default keyboard layout when you reboot. To make it persistent see: 

[https://wiki.archlinux.org/index.php/Keyboard_configuration_in_Xorg#Using_X_configuration_files](https://wiki.archlinux.org/index.php/Keyboard_configuration_in_Xorg#Using_X_configuration_files)

## Usage

```
(Right) ALT + ' = æ
        ALT + a = ä
        ALT + o = ö
        ALT + 5 = €
        ALT + : = ø
        ALT + [ = å
        ALT + SHIFT + ' = Æ
        ALT + SHIFT + a = Ä
        ALT + SHIFT + o = Ö
        ALT + SHIFT + : = Ø
        ALT + SHIFT + [ = Å
```
