# wezconf

My [WezTerm](https://wezterm.org/) configuration, kept in sync across machines.

## Files

| File           | Purpose                                  |
| -------------- | ---------------------------------------- |
| `wezterm.lua`  | Entry point loaded by WezTerm            |
| `keybinds.lua` | Key bindings and key tables              |
| `colors.lua`   | Color scheme / palette                   |

WezTerm loads `wezterm.lua`, which in turn `require`s `colors` and `keybinds`,
so the whole directory needs to live at `~/.config/wezterm`.

## Setup on a new machine

WezTerm looks for its config at `~/.config/wezterm` (or `$XDG_CONFIG_HOME/wezterm`).
Clone this repo directly into that location:

```sh
git clone https://github.com/cawa102/wezconf.git ~/.config/wezterm
```

If `~/.config/wezterm` already exists, back it up first:

```sh
mv ~/.config/wezterm ~/.config/wezterm.bak
git clone https://github.com/cawa102/wezconf.git ~/.config/wezterm
```

Restart WezTerm (or press the reload-config key) and the settings take effect.

## Updating

Pull the latest config on any machine:

```sh
cd ~/.config/wezterm && git pull
```

After editing locally, push changes back:

```sh
cd ~/.config/wezterm && git add -A && git commit -m "update config" && git push
```
