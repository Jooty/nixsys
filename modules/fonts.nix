{pkgs, ...}: {
  fonts = {
    packages = with pkgs; [
      jost
      jetbrains-mono
      fira-code
      nerd-fonts.jetbrains-mono
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      font-awesome
    ];

    fontconfig = {
      enable = true;
      allowBitmaps = true;
      defaultFonts = {
        monospace = ["JetBrainsMono Nerd Font" "Noto Color Emoji"];
        serif = ["Noto Serif" "Noto Color Emoji"];
        sansSerif = ["Noto Sans" "Noto Color Emoji"];
        emoji = ["Noto Color Emoji"];
      };
      hinting.style = "full";
    };
  };
}
