{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      hello = pkgs.hello;

      wallpaper = builtins.path {
        path = ./.;
        name = "lennas-wallpaper";
      };

      default = inputs.self.packages.${system}.wallpaper;
    }) inputs.nixpkgs.legacyPackages;
  };
}
