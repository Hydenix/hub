{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.hub;
      hub = self.modules.homeManager.hub;
    };

    # Use it as `package = pkgs.hub` once the overlay is applied.
    overlays.default = final: _prev: {
      hub = final.callPackage ./hub/_package.nix { src = inputs.src-hub; };
    };
  };
}