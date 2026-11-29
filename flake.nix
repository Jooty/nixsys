{
  description = "nixsys: my user layer (apps, shell, Plasma 6 and the Gestalt look)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    gestalt = {
      url = "git+https://github.com/Jooty/gestalt.git?ref=main";
      flake = false;
    };
    claude-desktop = {
      url = "github:poeck/claude-desktop-nix-flake/55ba585546fe222bf18f391a98c1ee60f79684d2";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, plasma-manager, gestalt, claude-desktop, ... } @ inputs: let
    system = "x86_64-linux";
    unfree = import ./modules/unfree.nix;
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfreePredicate = pkg: builtins.elem (nixpkgs.lib.getName pkg) unfree;
      overlays = [ claude-desktop.overlays.default ];
    };
    homeModules = [
      plasma-manager.homeModules.plasma-manager
      ./home
    ];
    profiles = [ "behemoth" "pebble" "tidy" ];
    users = [ "makima" "gestalt" ];
    mockup = profile: nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit inputs profile homeModules; };
      modules = [
        home-manager.nixosModules.home-manager
        self.nixosModules.desktop
        { nixpkgs.pkgs = pkgs; }
        ./mockups
      ];
    };
  in {
    homeConfigurations = nixpkgs.lib.listToAttrs (nixpkgs.lib.concatMap (user: map (profile: {
      name = "${user}@${profile}";
      value = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = homeModules ++ [
          ./hosts/${profile}
          { home.username = user; home.homeDirectory = "/home/${user}"; home.stateVersion = "26.05"; }
        ];
        extraSpecialArgs = { inherit inputs; };
      };
    }) profiles) users);
    nixosModules.desktop = import ./modules;
    nixosConfigurations = nixpkgs.lib.genAttrs (map (profile: "mockup-${profile}") profiles) (name: mockup (nixpkgs.lib.removePrefix "mockup-" name));
    checks.${system} = nixpkgs.lib.genAttrs profiles (profile: import ./tests/bar-shot.nix {
      inherit pkgs inputs homeModules home-manager profile;
      desktopModule = self.nixosModules.desktop;
    });
    devShells.${system}.default = pkgs.mkShell {
      name = "nixsys";
      packages = with pkgs; [ nil git alejandra ];
    };
    formatter.${system} = pkgs.alejandra;
  };
}
