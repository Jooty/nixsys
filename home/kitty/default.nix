{ inputs, ... }: let
  colors = import ../theme/colors.nix { inherit inputs; };
in {
  programs.kitty = {
    enable = true;
    shellIntegration.enableFishIntegration = true;
    settings = (import ./settings.nix colors) // {
      shell = "fish";
      confirm_os_window_close = 0;
      background_opacity = "0.95";
      font_family = "Fira Code";
      font_size = 10;
    };
  };
}
