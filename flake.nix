{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    stylix.url = "github:danth/stylix";
    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager.url = "github:nix-community/plasma-manager";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
    hyprland.url = "github:hyprwm/Hyprland";
    ambxst.url = "github:Axenide/Ambxst";
    nvf.url = "github:notashelf/nvf";
    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";
    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    kwin-temporary-virtual-desktops = {
      url = "github:Ubiquitine/temporary-virtual-desktops";
      flake = false;
    };
    kwin-fullscreenopacity = {
      url = "github:Zineffable1/kwin-FSopacity";
      flake = false;
    };
    layan-kde-theme = {
      url = "github:vinceliuice/Layan-kde";
      flake = false;
    };
    sweet-kde-theme = {
      url = "github:EliverLara/Sweet/nova";
      flake = false;
    };
  };

  outputs = inputs:
      let
        module = import ./modules; 
        vars = import ./variables.nix;
      in {
        systems = [ "x86_64-linux" ];

        nixosConfigurations.gnome = inputs.nixpkgs.lib.nixosSystem {

          system = "x86_64-linux";
          specialArgs = { inherit inputs vars; currConf = "gnome"; };
          modules = [
            module.nixos.mainConf
            module.nixos.sysBase
            module.nixos.sysTheme
            module.nixos.gnome
            module.nixos.zsh
            inputs.home-manager.nixosModules.home-manager {
              home-manager.extraSpecialArgs = { inherit inputs vars; currConf = "gnome"; };
              home-manager.users.${vars.user}.imports = [
                module.home.gnome
                module.home.homeBase
                module.home.homePkgs
                module.home.nvim
                module.home.vscodium
                module.home.alacritty
                module.home.zsh
                module.home.pointerTheme
              ];
            }
          ];
        };

        nixosConfigurations.hyprland = inputs.nixpkgs.lib.nixosSystem {

          system = "x86_64-linux";
          specialArgs = { inherit inputs vars; currConf = "hyprland"; };
          modules = [
            module.nixos.mainConf
            module.nixos.sysBase
            module.nixos.sysTheme
            module.nixos.hyprland
            module.nixos.zsh
            inputs.ambxst.nixosModules.default
            inputs.home-manager.nixosModules.home-manager {
              home-manager.extraSpecialArgs = { inherit inputs vars; currConf = "hyprland"; };
              home-manager.users.${vars.user}.imports = [
                module.home.hyprland
                module.home.homeBase
                module.home.homePkgs
                module.home.alacritty
                module.home.vscodium
                module.home.zsh
                module.home.pointerTheme
                module.home.nvim
                module.home.devshellCreator
              ];
            }
          ];
        };

        nixosConfigurations.niri = inputs.nixpkgs.lib.nixosSystem {

          system = "x86_64-linux";
          specialArgs = { inherit inputs vars; currConf = "niri"; };
          modules = [
            module.nixos.mainConf
            module.nixos.sysBase
            module.nixos.sysTheme
            module.nixos.zsh
            module.nixos.niri
            inputs.ambxst.nixosModules.default
            inputs.home-manager.nixosModules.home-manager {
              home-manager.extraSpecialArgs = { inherit inputs vars; currConf = "niri"; };
              home-manager.users.${vars.user}.imports = [
                module.home.niri
                module.home.homeBase
                module.home.homePkgs
                module.home.vscodium
                module.home.alacritty
                module.home.zsh
                module.home.pointerTheme
                module.home.nvim
                module.home.devshellCreator
                module.home.helium
                module.home.vivaldi
                module.home.zenBrowser
                module.home.dropDownGhostty
              ];
            }
          ];
        };

        nixosConfigurations.plasma = inputs.nixpkgs.lib.nixosSystem {

          system = "x86_64-linux";
          specialArgs = { inherit inputs vars; currConf = "plasma"; };
          modules = [
            module.nixos.mainConf
            module.nixos.sysBase
            module.nixos.sysTheme
            module.nixos.zsh
            module.nixos.plasma
            inputs.ambxst.nixosModules.default
            inputs.home-manager.nixosModules.home-manager {
              home-manager.extraSpecialArgs = { inherit inputs vars; currConf = "plasma"; };
              home-manager.users.${vars.user}.imports = [
                module.home.homeBase
                module.home.homePkgs
                module.home.vscodium
                module.home.alacritty
                module.home.zsh
                module.home.pointerTheme
                module.home.nvim
                module.home.devshellCreator
                module.home.helium
                module.home.vivaldi
                module.home.zenBrowser
                module.home.dropDownGhostty
                module.home.plasma
              ];
            }
          ];
        };

      };
}
