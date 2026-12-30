# Idempotent Desktop [![build](https://github.com/ksevelyar/idempotent-desktop/actions/workflows/build.yml/badge.svg)](https://github.com/ksevelyar/idempotent-desktop/actions/workflows/build.yml)

![hyprland](/assets/screens/hyprland.png)
![hyprland](/assets/screens/neovim.png)

## Overview
* Multiple [hosts](https://github.com/ksevelyar/idempotent-desktop/tree/main/hosts), each containing multiple [users](https://github.com/ksevelyar/idempotent-desktop/tree/main/users)
* All hosts are connected with [WireGuard](doc/amnesia-wg.md) and RustDesk
* Build custom packages once and share them between all nodes with [nix-bin](https://github.com/ksevelyar/nix-bin)
* [Persistent USB](doc/persistent-usb.md) for quick setup and maintenance of workstations

## Linux as an IDE
* [Neovim with LSP and TS](https://github.com/ksevelyar/idempotent-desktop/blob/main/users/shared/nvim/init.lua) that automatically loads Nix flakes
* Tiling with [Hyprland](https://github.com/ksevelyar/idempotent-desktop/blob/main/users/ksevelyar/hk47/hypr/hyprland.lua)
* [Fish](doc/fish.md), direnv, alacritty, ripgrep, fd, fzf, [zoxide][zoxide], [delta][delta]
* Screenshot and screen recording
* Pixel color picker

## Agents
* [Shodan](https://github.com/ksevelyar/shodan), a terminal agent with switchable system prompts and token-efficient tools
* [Blender with MCP](packages/blender.nix)
* [Playwright CLI](packages/playwright.nix)

## Security
* [Encrypted root with LUKS2](doc/encrypted-root.md)
* [Secrets with agenix and gopass](doc/secrets.md)
* browserpass and [uBlock](https://github.com/gorhill/uBlock)

## Chill
* [Wine, Steam, RetroArch](doc/games.md)
* mpv, swayimg, spotify

[delta]: https://github.com/dandavison/delta
[zoxide]: https://github.com/ajeetdsouza/zoxide
