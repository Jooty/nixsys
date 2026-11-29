{ ... }: {
  imports = [
    ./theme
    ./apps
    ./fish
    ./firefox
    ./kitty
    ./programming
    ./vscode
    ./plasma
  ];

  programs.home-manager.enable = true;
  xdg.enable = true;
}
