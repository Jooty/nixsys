{ config, pkgs, ... }: {
  home.sessionVariables.MOZ_USE_XINPUT2 = "1";

  programs.firefox = {
    enable = true;
    profiles.${config.home.username} = {
      search = {
        default = "google";
        force = true;
      };
      settings = {
        "general.smoothScroll" = true;
        "browser.toolbars.bookmarks.visibility" = "always";
      };
    };
  };
}
