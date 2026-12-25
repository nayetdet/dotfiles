{
  description = "Nayetdet's Flake";

  inputs = {
    # Nix
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Nautilus Extensions
    nautilus-my-computer = {
      url = "github:yannmasoch/nautilus-my-computer?dir=packaging/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Development Tools
    lazyvim = {
      url = "github:pfassina/lazyvim-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # LLM Agent Tools
    computer-use-linux = {
      url = "github:agent-sh/computer-use-linux";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      systems = nixpkgs.lib.unique (map (host: host.system) (builtins.attrValues hosts));
      hosts = nixpkgs.lib.mapAttrs mkHost {
        desktop = { };
        laptop = { };
      };

      mkPkgs = system: nixpkgs.legacyPackages.${system};
      mkHost =
        id: overrides:
        nixpkgs.lib.recursiveUpdate {
          system = "x86_64-linux";
          stateVersion = "26.05";
          user = {
            username = "nayetdet";
            name = "João Pedro Moreira";
          };

          theme = {
            theme = "blue";
            folderTheme = "blue";
            iconTheme = "Papirus-Dark";
          };
        } overrides
        // {
          inherit id;
        };

      mkConfiguration =
        host:
        nixpkgs.lib.nixosSystem {
          inherit (host) system;
          specialArgs = { inherit self inputs host; };
          modules = [
            (self + /hosts/${host.id}/default.nix)
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useUserPackages = true;
                extraSpecialArgs = { inherit self inputs host; };
                users.${host.user.username} = import (self + /home/${host.id}/default.nix);
                backupFileExtension = "backup";
              };
            }
          ];
        };
    in
    {
      formatter = nixpkgs.lib.genAttrs systems (
        system:
        let
          pkgs = mkPkgs system;
        in
        pkgs.nixfmt-tree
      );

      checks = nixpkgs.lib.genAttrs systems (
        system:
        let
          pkgs = mkPkgs system;
        in
        {
          check =
            pkgs.runCommand "check"
              {
                nativeBuildInputs = with pkgs; [
                  nixfmt-tree
                  statix
                  deadnix
                ];
              }
              ''
                cd ${self}
                treefmt --ci
                statix check
                deadnix --no-lambda-pattern-names --fail .
                touch $out
              '';
        }
      );

      nixosConfigurations = nixpkgs.lib.mapAttrs (_: mkConfiguration) hosts;
    };
}
