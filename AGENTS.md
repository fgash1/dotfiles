# Repository Guidelines

## Project Structure & Module Organization

This repository stores personal dotfiles for NixOS and macOS, plus agent
configuration. Top-level directories map directly to target config locations,
usually under `~/.config`. Examples: `hypr/`, `waybar/`, `alacritty/`,
`fish/`, `nvim/`, `ranger/`, `rofi/`, and `kanata/`. Shared
single-file configs live at the root, such as `starship.toml`, `.tmux.conf`,
and `.prettierrc`. Agent-related files are grouped under `.claude/`,
`.codex/`, and `.agents/`. Images and other visual assets belong in `images/`.

The NixOS system is a flake: `flake.nix` builds the `laptop` and `desktop` hosts
from `nixos/hosts/<host>/`, shared modules in `nixos/modules/`, and home-manager
in `nixos/home/`. home-manager symlinks every entry in `links.Linux` back into
this repo. On macOS, `install.sh` links the entries in `links.Darwin`.

## Build, Test, and Development Commands

Validate changes with the tool that owns the config:

```bash
sudo nixos-rebuild switch --flake .#<host>   # Apply NixOS changes (laptop | desktop)
nixos-rebuild build --flake .#<host>         # Build without switching
./install.sh                    # macOS only: symlink configs into the home directory
fish_indent -w fish/**/*.fish   # Format Fish shell functions when available
stylua nvim/**/*.lua            # Format Neovim Lua config when available
prettier --write '**/*.{md,json,yml,yaml}' # Format supported text configs
```

Flakes only see git-tracked files, so `git add` new files before building. Keep
secrets out of the Nix config; the repository is public. Run `./install.sh` only
after reviewing its symlink targets; it overwrites existing symlinks.

## Coding Style & Naming Conventions

Keep configuration files readable and minimal. Use 4-space indentation where the
format allows it, matching `.prettierrc`. Lua modules under `nvim/lua/` use
lowercase file names and focused plugin config files, for example
`nvim/lua/pluginsConf/telescope.lua`. Shell scripts should use `bash`, quote
variables, and prefer small helper functions like `lns()` in `install.sh`.
Don't write comments in code or config here; explanations belong in the commit
message.

## Testing Guidelines

No automated test suite is defined. Test by loading the affected application:
start a new Fish shell after editing `fish/`, run Neovim after editing `nvim/`,
run `hyprctl reload` after Hyprland changes, and build the affected host
after editing `flake.nix` or `nixos/`. For scripts, run:

```bash
bash -n install.sh
bash -n .claude/hooks/*.sh
```

When changing agent hooks, verify they fail safely and do not expose secret
paths such as `.env`, private keys, or cloud credentials.

## Commit & Pull Request Guidelines

Use concise Conventional Commit style observed in history:
`chore(claude): update settings`, `feat: update install script`, or
`chore(nvim): add md treesitter parsers`. Keep the scope tied to the affected
tool or directory when useful.

Pull requests should explain the changed tool, list manual validation performed,
and note any new dependency or package requirement. Include screenshots only for
visual changes such as `hypr`, `waybar`, `rofi`, or terminal theme updates.

## Security & Configuration Tips

Do not commit machine-specific secrets, tokens, SSH keys, `.env` files, or cloud
credentials. Prefer placeholders and document required local setup in `README.md`.
