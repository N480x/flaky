{
  description = " Flaky, Multios, btrfs, ... ";

  inputs = {
    # This is pointing to an unstable release.
    # If you prefer a stable release instead, you can this to the latest number shown here: https://nixos.org/download
    # i.e. nixos-24.11
    # Use `nix flake update` to update the flake to the latest revision of the chosen release channel.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs = inputs@{ self, nixpkgs, ... }: {
    # NOTE: 'nixos' is the default hostname
    nixosConfigurations = {
      n480x = nixpkgs.lib.nixosSystem {
        modules = [ 
          ./modules/common.nix
          ./modules/common-laptop.nix
          ./modules/users/mekuxh.nix
          ./modules/hardware/n480x-hw.nix
          ./hosts/laptop/n480x-config.nix 
        ];
      };
      dextop = nixpkgs.lib.nixosSystem {
        modules = [ 
          ./modules/common.nix
          ./modules/common-dextop.nix
          ./modules/users/mekuxh.nix
          ./modules/hardware/ndex-hw.nix
          ./hosts/laptop/ndex-config.nix 
        ];
      };
      nxlab = nixpkgs.lib.nixosSystem {
        modules = [ 
          ./modules/common.nix
          ./modules/common-server.nix
          ./modules/users/mekuxh.nix
          ./modules/hardware/nxlab-hw.nix
          ./hosts/laptop/nxlab-config.nix 
        ];
      };
    };
  };
}

