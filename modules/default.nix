{ pkgs, lib, inputs, config, ... }: let
  theme = import ../home/theme/package.nix { inherit pkgs inputs; };
in {
  imports = [ ./fonts.nix ];

  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  services.displayManager.defaultSession = "plasma";

  programs.fish.enable = true;
  environment.systemPackages = [ theme ];
  environment.pathsToLink = [ "/share/aurorae" ];
  fonts.packages = [ theme ];

  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) (import ./unfree.nix);
  nixpkgs.overlays = [ inputs.claude-desktop.overlays.default ];
}
