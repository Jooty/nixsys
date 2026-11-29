{ lib, bar, laptop }: let
  STATUS_LINE_HEIGHT = 26;
  STRIP_BAR_HEIGHT = 30;
  FLOATING_BAR_HEIGHT = 34;
  DOCK_HEIGHT = 44;
  FLOATING_BAR_LENGTH = 1100;

  PINNED_APPS = [
    "applications:kitty.desktop"
    "preferred://browser"
    "preferred://filemanager"
    "applications:discord.desktop"
    "applications:code.desktop"
    "applications:github-desktop.desktop"
  ];

  LAUNCHER = "com.ctrldevil.gestalt.launcher";
  WINDOW_TITLE = "com.ctrldevil.gestalt.windowtitle";
  READOUT = "com.ctrldevil.gestalt.readout";
  CLOCK = "com.ctrldevil.gestalt.clock";
  SPACER = "org.kde.plasma.panelspacer";

  COMMON_TRAY_SHOWN = [
    "org.kde.plasma.networkmanagement"
    "org.kde.plasma.volume"
    "org.kde.plasma.notifications"
    "org.kde.plasma.devicenotifier"
    "org.kde.kdeconnect"
    "org.kde.kscreen"
    "org.kde.plasma.keyboardlayout"
    "org.kde.plasma.weather"
  ];
  LAPTOP_TRAY_SHOWN = [ "org.kde.plasma.battery" "org.kde.plasma.brightness" ];
  DESKTOP_TRAY_HIDDEN = [ "org.kde.plasma.battery" "org.kde.plasma.brightness" ];
  COMMON_TRAY_HIDDEN = [
    "org.kde.plasma.bluetooth"
    "org.kde.plasma.mediacontroller"
    "org.kde.plasma.clipboard"
  ];

  tray = {
    systemTray.items = {
      shown = COMMON_TRAY_SHOWN ++ lib.optionals laptop LAPTOP_TRAY_SHOWN;
      hidden = COMMON_TRAY_HIDDEN ++ lib.optionals (!laptop) DESKTOP_TRAY_HIDDEN;
    };
  };

  iconDock = { iconTasks.launchers = PINNED_APPS; };
  openWindowIcons = {
    iconTasks = {
      launchers = [ ];
      behavior.showTasks.onlyInCurrentDesktop = false;
    };
  };
  workspaceSquares = {
    name = "org.kde.plasma.pager";
    config.General.displayedText = "None";
  };
  taskStrip = {
    name = "org.kde.plasma.taskmanager";
    config.General.launchers = PINNED_APPS;
  };
  pager = "org.kde.plasma.pager";

  bars = {
    A = [
      {
        location = "top";
        height = STATUS_LINE_HEIGHT;
        floating = false;
        hiding = "none";
        lengthMode = "fill";
        opacity = "opaque";
        widgets = [ LAUNCHER WINDOW_TITLE READOUT tray CLOCK ];
      }
      {
        location = "bottom";
        height = DOCK_HEIGHT;
        floating = true;
        hiding = "autohide";
        lengthMode = "fit";
        alignment = "center";
        opacity = "opaque";
        widgets = [ iconDock ];
      }
    ];
    B = [
      {
        location = "top";
        height = STRIP_BAR_HEIGHT;
        floating = false;
        hiding = "none";
        lengthMode = "fill";
        opacity = "opaque";
        widgets = [ LAUNCHER pager taskStrip READOUT tray CLOCK ];
      }
    ];
    C = [
      {
        location = "top";
        height = FLOATING_BAR_HEIGHT;
        floating = true;
        hiding = "none";
        minLength = FLOATING_BAR_LENGTH;
        maxLength = FLOATING_BAR_LENGTH;
        alignment = "center";
        opacity = "opaque";
        widgets = [ LAUNCHER workspaceSquares openWindowIcons READOUT tray CLOCK ];
      }
    ];
  };
in
bars.${bar}
