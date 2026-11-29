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

My user layer: apps, shell, editor and a Plasma 6 desktop in the Gestalt look. Gestalt owns the machines, so `hosts` holds only per-machine user profiles.

## :open_book: Table of contents

+ :house_with_garden: [home](home)          ‣ Software and settings (home-manager, plasma-manager)
  - :art: [theme](home/theme)               ‣ Gestalt colours and the top bar choice
  - :stars: [plasma](home/plasma)           ‣ Plasma 6 settings and the three top bars
  - :cat: [kitty](home/kitty), :fish: [fish](home/fish), :fox_face: [firefox](home/firefox), [vscode](home/vscode), [apps](home/apps)
+ :electric_plug: [modules](modules)        ‣ NixOS desktop module (Plasma 6 on Wayland, fonts)
+ :framed_picture: [assets](assets)         ‣ Wallpapers, including my current one
+ :test_tube: [mockups](mockups)            ‣ Throwaway VMs used to look at the top bars
+ :bust_in_silhouette: [hosts](hosts)       ‣ Per-machine profiles: behemoth, tidy, pebble

## :sparkles: Gestalt look

Colours, the colour scheme, window decoration, Plasma style and the bar widgets come from the Gestalt repo (`theme/tokens.toml`, `desktop/kde`). On a Gestalt node they come from the node's own packages: the node overrides the flake input `gestalt` with its local copy, so nothing private is fetched. Everywhere else the input `gestalt` is the fallback, and that repo is private, so building there needs access to it. Nothing here copies its values.

Top bars (`nixsys.bar` = `A`, `B` or `C`; the default and the one in use is `C`):

+ **A** status line: machine name, window title, CPU and memory, tray, clock, plus a small auto-hide dock
+ **B** A with a workspace and task strip in the middle and a thin gold rule under the bar
+ **C** a floating bar with corner brackets and the icons of the open windows

Try one in a VM: `nix build .#nixosConfigurations.mockup-behemoth.config.system.build.vm`, then run `result/bin/run-nixsys-mockup-vm`.

## :rocket: Use it

Configurations are named `<user>@<machine>`: users `makima` (the desktop PC's user) and `gestalt` (the user of a Gestalt node's desktop), machines `behemoth`, `tidy` and `pebble`.

+ **On a Gestalt node:** put `user_layer = "github:Jooty/nixsys#gestalt@tidy"` in `owner.toml` when writing the install stick. After the first desktop login the node applies it by itself, and again daily and whenever the file `/etc/gestalt/user-layer` changes.
+ **Anywhere else with Nix:** `nix run home-manager -- switch --flake github:Jooty/nixsys#makima@behemoth`

## :package: What each machine gets

| | behemoth | tidy | pebble |
| --- | :---: | :---: | :---: |
| Firefox | yes | yes | yes |
| kitty, fish (with starship) | yes | yes | yes |
| python3, nodejs, gcc, cargo, rustc, rust-analyzer | yes | yes | yes |
| Gestalt KDE theme, bar C, wallpaper | yes | yes | yes |
| VS Code with its extensions | yes | no | no |
| Claude Desktop | yes | no | no |
| Discord, GitHub Desktop | yes | no | no |
| Battery and brightness in the tray | no | yes | yes |
| Wi-Fi in the tray | yes | yes | yes |

Unfree packages are allowed by name only (`modules/unfree.nix`).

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
