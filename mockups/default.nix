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
