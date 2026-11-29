{ inputs, pkgs, ... }: let
  colors = import ../theme/colors.nix { inherit inputs; };
in {
  home.packages = with pkgs; [ fira-code nerd-fonts.jetbrains-mono ];

  programs.kitty = {
    enable = true;
    shellIntegration.enableFishIntegration = true;
    settings = (import ./settings.nix colors) // {
      shell = "fish";
      confirm_os_window_close = 0;
      background_opacity = "0.95";
      font_family = "Fira Code";
      font_size = 10;
      symbol_map = "U+E000-U+F8FF,U+F0000-U+FFFFD JetBrainsMono Nerd Font Mono";
    };
  };
}
