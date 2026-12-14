# Configs

A repo containing my configs for tools in my workspaces

## Installation

To install on a new machine:

```bash
git clone git@github.com:atmask/configs.git
./configs/install.sh      # add -n for a dry run
```

`install.sh` symlinks each config into `~/.config` and is safe to re-run. Anything it
would replace is moved to `~/.config/.configs-backup-<timestamp>/`. When adding a new
config to the repo, add a `link` line for it in `install.sh`. New herdr-app layouts,
mods and themes are picked up automatically.

## Starship

Starship is customizable terminal prompt. To ensure it runs when the session starts you
should have the following in your profile or bashrc:

```bash
eval "$(starship init bash)"
```

## Nvim

My nvim configurations. There are a couple of dependencies that need to be installed before using this configuration.

### Pre-requisites:

- `neovim` ^0.10.0 (Using 0.11.0 requires changes `mason` and `mason-lspconfig` v2)
- nerd font installed on terminal (eg. firacode or font-meslo-lg-nerd-font)
- `ripgrep` installed

> When using the configuration for the first time, run `:Lazy` and then 'I' in the modal to install all the plugins.

## Kitty

Configs are also included for the kitty terminal emulator

# Keymaps

## NVim

**Explorer**

- `spc + ee`: Toggle File Explorer
- `spc + ef`: Open file Explorer at current file
- `spc + er`: Refresh File Explorer

**Search (Telescope)**

- `spc + ff`: Find file
- `spc + fs`: Find string
- `spc + fc`: Find string under cursor
- `spc + fr`: Search in recent files
- `spc + ft`: Find TODOs / Anchor comments (e.g. BUG, HACK, TODO)

**Navigation**

- `<C-o>`: Forward through telescope history
- `<C-i>`: Backward through telescope history

**Tabs**

- `spc + to`: Open new tab
- `spc + tx`: Close tab
- `spc + tn`: Next tab
- `spc + tp`: Previous tab
- `spc + tf`: Open current buffer in new tab

**Splits**

- `spc + sh`: Split horizontal
- `spc + sv`: Split vertical
- `spc + sm`: Toggle maximize split
- `spc + sx`: Close split
- `spc + se`: Make splits equal

## Kitty

- `cmd+t`: New tab
- `cmd+w`: Close tab
- `cmd+^+[`: Previous Tab
- `cmd+^+]`: Next tab
- `cmd+^+i`: Rename tab
- `ctrl+^+,`: Move tab left
- `ctrl+^+.`: Move tab right

## Neru

Keyboard-driven mouse control ([y3owk1n/neru](https://github.com/y3owk1n/neru)). Reload after editing with `neru config reload`.

**Mouse mode** (`cmd+shift+m`)

- `h j k l`: Move cursor (hold to glide)
- `shift + h j k l`: Jump 100px
- `s`: Toggle fast mode
- `spc`: Left click
- `r`: Right click
- `m , . /`: Scroll left / down / up / right
- `d` then `u`: Press and release the left button (drag)
- `f` / `g`: Switch to hints / grid
- `esc`: Leave

**Bisect** (`cmd+shift+b`)

- `h j k l`: Cut to the left / bottom / top / right half
- `e i c n`: Cut to the top-left / top-right / bottom-left / bottom-right quadrant
- `spc`: Left click
- `r`: Reset to the full screen
- `backspace`: Undo the last cut
