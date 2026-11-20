{
    description = "NixOS for Gaming PC";

    inputs = {
        nixpkgs.url = "nixpkgs/nixos-26.05";
        home-manager = {
            url = "github:nix-community/home-manager/release-26.05";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        niri = {
            url = "github:sodiboo/niri-flake";
            inputs.niri-unstable.url = "github:urayde/niri";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { self, nixpkgs, home-manager, niri, ... }: {
        nixosConfigurations.anabasis = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            modules = [
                ./configuration.nix
                ./gaming.nix
                { nixpkgs.overlays = [ niri.overlays.niri ]; }
                home-manager.nixosModules.home-manager
                {
                    home-manager = {
                        useGlobalPkgs = true;
                        useUserPackages = true;
                        users.akmal = import ./home.nix;
                        backupFileExtension = "backup";
                    };
                }
            ];
        };
    };
}


