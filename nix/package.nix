{ inputs, ... }:
let
  build = pkgs: pkgs.callPackage ./_package.nix { inherit (inputs) src hyde-hub; };
in
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages = {
        hub = build pkgs;
        default = self'.packages.hub;
      };
      checks.hub = self'.packages.hub;
    };

  # For consumers that want it built with their own nixpkgs.
  flake.overlays.default = final: _prev: { hub = build final; };
}
