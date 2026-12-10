{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    lennafetch.url = "path:./lennafetch";
    wallpaper.url = "path:./Wallpaper";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      lennafetch = inputs.lennafetch.packages.aarch64-darwin.default;
      #default = inputs.self.packages.${system}.hello;
      wallpaper = inputs.wallpaper;
    }) inputs.nixpkgs.legacyPackages;
  };
}
