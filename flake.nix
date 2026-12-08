{
  description = "NixOS developer workstation: Docker, Git, pre-commit, modern CLI tooling";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Every VS Code Marketplace / Open VSX extension, refreshed daily.
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nix-vscode-extensions,
      ...
    }:
    let
      settings = import ./settings.nix;
      inherit (settings) system;

      pkgs = nixpkgs.legacyPackages.${system};

      # `pkgs.unstable.<name>` gives access to bleeding-edge packages when needed.
      unstableOverlay = _final: _prev: {
        unstable = import nixpkgs-unstable {
          inherit system;
          config.allowUnfree = true;
        };
      };
    in
    {
      nixosConfigurations.${settings.hostname} = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit settings; };
        modules = [
          {
            nixpkgs.overlays = [
              unstableOverlay
              nix-vscode-extensions.overlays.default
            ];
          }
          ./hosts/workstation
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "hm-backup";
              extraSpecialArgs = { inherit settings; };
              users.${settings.username} = import ./home;
            };
          }
        ];
      };

      # Try the whole system in a throwaway QEMU VM: `nix run .#vm`
      packages.${system}.vm = self.nixosConfigurations.${settings.hostname}.config.system.build.vm;
      apps.${system}.vm = {
        type = "app";
        program = "${self.packages.${system}.vm}/bin/run-${settings.hostname}-vm";
      };

      # Tooling for working on this repository: `nix develop`
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          nixfmt
          statix
          deadnix
          nil
          pre-commit
        ];
        shellHook = ''
          [ -d .git ] && pre-commit install --install-hooks >/dev/null 2>&1 || true
        '';
      };

      formatter.${system} = pkgs.nixfmt-tree;
    };
}
