{ lib, pkgs, profile, homeModules, inputs, ... }: let
  USER = "makima";
  VM_MEMORY_MEGABYTES = 6144;
  VM_CORES = 4;
  autostart = name: command: {
    "autostart/${name}.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=${name}
      Exec=${command}
    '';
  };
in {
  networking.hostName = "nixsys-mockup";
  boot.loader.grub.device = "nodev";
  fileSystems."/" = { device = "/dev/disk/by-label/nixos"; fsType = "ext4"; };

  users.users.${USER} = {
    isNormalUser = true;
    initialHashedPassword = "";
    shell = pkgs.fish;
  };
  services.displayManager.autoLogin = { enable = true; user = USER; };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    sharedModules = homeModules ++ [ ../hosts/${profile} ];
    users.${USER} = {
      home.stateVersion = "26.05";
      programs.plasma.configFile = {
        kwalletrc.Wallet.Enabled = false;
        kwinrulesrc = {
          General = { count = 3; rules = "1,2,3"; };
          "1" = { Description = "mockup kitty"; wmclass = "kitty"; wmclassmatch = 1; position = "120,200"; positionrule = 2; size = "900,520"; sizerule = 2; };
          "2" = { Description = "mockup firefox"; wmclass = "firefox"; wmclassmatch = 1; position = "560,130"; positionrule = 2; size = "1100,720"; sizerule = 2; };
          "3" = { Description = "mockup code"; wmclass = "code"; wmclassmatch = 1; position = "300,330"; positionrule = 2; size = "1100,640"; sizerule = 2; };
        };
      };
      xdg.configFile =
        autostart "kitty" "kitty"
        // autostart "firefox" "firefox"
        // autostart "code" "code --disable-gpu";
    };
  };

  virtualisation.vmVariant.virtualisation = {
    memorySize = VM_MEMORY_MEGABYTES;
    cores = VM_CORES;
    graphics = true;
    resolution = { x = 1920; y = 1080; };
  };

  system.stateVersion = "26.05";
}
