<div align="center">
<h1>
<img width="96" src="https://files.artturin.com/files/nixoscolorful.svg"></img> <br>
  nixsys
</h1>
<img src="https://i.ibb.co/mRpx9px/07-19-23.png"></img>
<p>
  Screenshot updated: 2023-06-17 (new Gestalt look coming)
</p>
</div>

My user layer: apps, shell, editor and a Plasma 6 desktop in the Gestalt look. Machines (hosts) are Gestalt's job now, so this repo no longer has any.

## :open_book: Table of contents

+ :house_with_garden: [home](home)          ‣ Software and settings (home-manager, plasma-manager)
  - :art: [theme](home/theme)               ‣ Gestalt colours and the top bar choice
  - :stars: [plasma](home/plasma)           ‣ Plasma 6 settings and the three top bars
  - :cat: [kitty](home/kitty), :fish: [fish](home/fish), :fox_face: [firefox](home/firefox), [vscode](home/vscode), [apps](home/apps)
+ :electric_plug: [modules](modules)        ‣ NixOS desktop module (Plasma 6 on Wayland, fonts)
+ :framed_picture: [assets](assets)         ‣ Wallpapers, including my current one
+ :test_tube: [mockups](mockups)            ‣ Throwaway VMs used to look at the three top bars

## :sparkles: Gestalt look

Colours, the colour scheme, window decoration, Plasma style and the bar widgets come from the Gestalt repo (`theme/tokens.toml`, `desktop/kde`), taken as the flake input `gestalt`. That repo is private, so building needs access to it. Nothing here copies its values.

Top bars (`nixsys.bar` = `A`, `B` or `C`):

+ **A** status line: machine name, window title, CPU and memory, tray, clock, plus a small auto-hide dock
+ **B** A with a workspace and task strip in the middle and a thin gold rule under the bar
+ **C** a floating bar with corner brackets

Try one in a VM: `nix build .#nixosConfigurations.mockup-a.config.system.build.vm`, then run `result/bin/run-nixsys-mockup-vm`.

## :package: Apps

Kitty, fish (with starship), Firefox, VS Code, Discord, GitHub Desktop and Claude Desktop. Unfree packages are allowed by name only (`modules/unfree.nix`).

Claude Desktop is not in nixpkgs. It comes from [poeck/claude-desktop-nix-flake](https://github.com/poeck/claude-desktop-nix-flake), pinned by commit. It packages the official `.deb` from Anthropic's apt repository and pins its hash. That is a supply-chain item: its maintainer's flake and the pinned `.deb` are trusted, and the pin is behind Anthropic's current release.

VS Code extensions are listed by name in `home/vscode/extensions.nix`; those nixpkgs packages are installed, the rest are listed but not installed.

## :wastebasket: Old

The previous version (NixOS hosts, Hyprland, Waybar, Awesome, Rofi, Plasma 5, catppuccin colours, zsh) is in git history before the `feat/gestalt-user-layer` branch.

## :busts_in_silhouette: Credit
+ [starrfox](https://github.com/StarrFox) - introduced nix, general help
+ [vale](https://github.com/vbe0201) - introduced nix, hyprland stuff
+ [Misterio77](https://github.com/Misterio77) - flake, and some other boilerplate
+ [notohh](https://github.com/notohh) - general dotfile, readme badges, and hyprland stuff
+ [adtya](https://github.com/adtya) - waybar config
+ [hlissner](https://github.com/hlissner) - security.nix (removed with the hosts)
+ [nix-community/plasma-manager](https://github.com/nix-community/plasma-manager) - Plasma settings in Nix
+ [poeck](https://github.com/poeck/claude-desktop-nix-flake) - Claude Desktop flake
+ Gestalt - the theme (tokens, KDE theme and bar widgets)
