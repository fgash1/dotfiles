## Configs are for:

One branch for both NixOS and macOS; OS-specific bits are handled per OS (see below).

-   Hyprland - Wayland compositor and tiling window manager (Linux).
-   AeroSpace - Tiling window manager (macOS).
-   Waybar - Status bar (Linux).
-   alacritty - Fast GPU-accelerated terminal.
-   fish (shell) + starship (customizable prompt).
-   Neovim - Vim fork (fully configured with LSPs, linters,
    parsers, auto-complete, and a bunch of plugins).
-   rofi - Application launcher and dmenu replacement (Linux).
-   ranger - Terminal file manager (Linux).
-   kanata - Key remapper (home row mods, caps-word, navigation layer).
-   tmux - Terminal multiplexer.
-   Claude Code (`.claude/`) and Codex CLI (`.codex/`) agent tooling.
-   NixOS (`flake.nix`, `nixos/`) - System and home-manager config for my laptop and desktop.

These are some of the tools that I use and have customized for my development workflow.

> [!CAUTION]
> Some of the configured files require external dependencies.  
> Make sure to carefully review the files you want to use.

## Usage:

### NixOS

```
$ git clone https://github.com/fgash1/dotfiles ~/dotfiles
$ sudo nixos-rebuild switch --flake ~/dotfiles#<host>
```

Hosts live in `nixos/hosts/` (`laptop`, `desktop`). home-manager links everything listed in `links.Linux` back into the repo, so edits apply immediately.

### macOS

```
$ git clone https://github.com/fgash1/dotfiles ~/dotfiles
$ ~/dotfiles/install.sh
```

> [!NOTE]
> The install script is idempotent — safe to re-run. It links everything listed in `links.Darwin`, replaces existing symlinks, and skips (with a warning) any destination that is a real file or directory.
