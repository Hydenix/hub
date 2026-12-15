# hydenix-hub

An optional [hydenix](https://github.com/ClementBobin/hydenix) extension for
[HyDE-Project/hub](https://github.com/HyDE-Project/hub): HyDE hub: optional shaders, btop, waybar modules, k9s and zenquotes.

The upstream source is not copied here. It is downloaded at the revision pinned in
`.tack/pins.lock.json` and packaged by Nix. Upstream's own license applies to it.

Pick add-ons with `components`: `retro-shader`, `btop`, `opentabletdriver`, `showmethekey` (from HyDE-Project/hub)
and `k9s`, `zenquotes` (from HyDE-Project/hyde-hub); none by default. The waybar modules are files only:
add them to your waybar config yourself. This repo replaces the separate hub and hyde-hub extensions.

## Use

Nothing is enabled by default. Add the module to your Home Manager config and switch it on:

```nix
# flake.nix (tack: add `hydenix-hub` to your .tack/pins.toml)
inputs.hydenix-hub.url = "github:ClementBobin/hydenix-hub";

# home-manager
imports = [ inputs.hydenix-hub.homeModules.default ];
hydenix.extensions.hub.enable = true;
```

The package is also available as `packages.<system>.default` and `overlays.default`.

## Develop

```sh
nix build            # build into ./result
nix develop          # dev shell (or `direnv allow`)
tack update src      # move to upstream's newest commit, then commit the lock
```
