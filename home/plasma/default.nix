{ config, pkgs, lib, inputs, ... }: let
  colors = import ../theme/colors.nix { inherit inputs; };
  theme = import ../theme/package.nix { inherit pkgs inputs; };
  bar = config.nixsys.bar;
  barTheme = import ./bars/theme.nix { inherit pkgs lib theme colors bar; };
  PLASMA_STYLE = if barTheme == null then "ctrldevil" else "ctrldevil-${lib.toLower bar}";
  AURORAE_THEME_ID = "__aurorae__svg__ctrldevil";
  TITLE_FONT = "Comfortaa,10,-1,5,700,0,0,0,0,0,0,0,0,0,0,1";
  ACCENT_RGB = lib.concatMapStringsSep "," (offset: toString (lib.trivial.fromHexString (builtins.substring offset 2 colors.accent))) [ 1 3 5 ];
  plasmoidIds = builtins.attrNames (builtins.readDir "${theme}/share/plasma/plasmoids");
  themeShare = "${theme}/share";
in {
  programs.plasma = {
    enable = true;

    workspace = {
      colorScheme = "CTRLDEVIL";
      theme = PLASMA_STYLE;
      iconTheme = "breeze-dark";
      cursor = {
        theme = "breeze_cursors";
        size = 24;
      };
      wallpaper = ../../assets/wallpapers/behemoth-2026-11.jpg;
    };

    kscreenlocker = {
      autoLock = false;
      lockOnResume = false;
      timeout = 0;
      appearance.wallpaper = ../../assets/wallpapers/behemoth-2026-11.jpg;
    };

    fonts.general = {
      family = "Noto Sans";
      pointSize = 10;
    };

    panels = import ./bars { inherit lib bar; laptop = config.nixsys.laptop; };

    configFile = {
      kdeglobals.General.AccentColor = ACCENT_RGB;
      kdeglobals.WM.activeFont = TITLE_FONT;
      kdeglobals.WM.inactiveFont = TITLE_FONT;
      kwinrc = {
        "org.kde.kdecoration2" = {
          library = "org.kde.kwin.aurorae";
          theme = AURORAE_THEME_ID;
        };
        Desktops = { Number = config.nixsys.desktops; Rows = 1; };
        EdgeBarrier.CornerBarrier = false;
        Effect-overview.BorderActivate = 9;
        Plugins.screenedgeEnabled = false;
        Xwayland.Scale = 1;
      };
    };
  };

  home.file =
    {
      ".local/share/color-schemes/CTRLDEVIL.colors".source = "${themeShare}/color-schemes/CTRLDEVIL.colors";
      ".local/share/aurorae/themes/ctrldevil".source = "${themeShare}/aurorae/themes/ctrldevil";
      ".local/share/plasma/desktoptheme/ctrldevil".source = "${themeShare}/plasma/desktoptheme/ctrldevil";
      ".local/share/plasma/plasmoids/dev.nixsys.clock".source = ./plasmoids/dev.nixsys.clock;
      ".local/share/plasma/plasmoids/dev.nixsys.taskbar".source = ./plasmoids/dev.nixsys.taskbar;
      ".config/gestalt/desktop.toml".text = ''
        label = "${config.nixsys.label}"
      '';
    }
    // lib.genAttrs (map (id: ".local/share/plasma/plasmoids/${id}") plasmoidIds) (path: {
      source = "${themeShare}/plasma/plasmoids/${lib.removePrefix ".local/share/plasma/plasmoids/" path}";
    })
    // lib.optionalAttrs (barTheme != null) {
      ".local/share/plasma/desktoptheme/${PLASMA_STYLE}".source = "${barTheme}/share/plasma/desktoptheme/${PLASMA_STYLE}";
    };

  fonts.fontconfig.enable = true;
  home.packages = [ theme ];
}
