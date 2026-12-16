<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/glow.svg?title=hub&amp;subtitle=optional+HyDE+add-ons&amp;logo=https%3A%2F%2Fraw.githubusercontent.com%2FHydenix%2F.github%2Fmain%2Fimg%2Fhydenix-icon-snowflake-hex-dark.svg&amp;mode=dark" />
</p>

<p align="center">
  <a href="https://github.com/Hydenix/hub"><img alt="GitHub stars" src="https://shieldcn.dev/github/Hydenix/hub/stars.svg" /></a>
  <a href="https://github.com/Hydenix/hub/commits"><img alt="Last commit" src="https://shieldcn.dev/github/Hydenix/hub/last-commit.svg" /></a>
  <a href="https://github.com/Hydenix/hub/actions/workflows/check.yml"><img alt="CI status" src="https://github.com/Hydenix/hub/actions/workflows/check.yml/badge.svg" /></a>
</p>

## Overview

An optional [hydenix](https://github.com/Hydenix/shell) extension for [HyDE-Project/hub](https://github.com/HyDE-Project/hub). It packages add-ons from `hub` and [hyde-hub](https://github.com/HyDE-Project/hyde-hub), and replaces the separate hub and hyde-hub extensions.

- 🧩 Pick only the components you want
- 🎨 Shader, btop and k9s theming
- 🔌 Off until you enable it

## Usage

Nothing is enabled by default.

### With flakes (`flake.lock`)

No tack needed. Add the input to your `flake.nix`:

```nix
inputs = {
  hydenix.url = "github:Hydenix/shell";
  hub.url = "github:Hydenix/hub";
};
```

```sh
nix flake lock            # records the version in flake.lock
nix flake update hub   # later: move to the newest commit
```

### With tack (`.tack/pins.toml`)

```toml
[inputs.hub]
url = "github:Hydenix/hub"
```

```sh
tack update hub
```

### Enable it

In your Home Manager config:

```nix
{ inputs, ... }:
{
  imports = [ inputs.hub.homeModules.default ];
  hydenix.extensions.hub = {
    enable = true;
    components = [ "btop" "k9s" ];
  };
}
```

Your module needs `inputs` passed in through `home-manager.extraSpecialArgs = { inherit inputs; };`, which the hydenix template already does.

## Options

All options live under `hydenix.extensions.hub`.

| Option | Default | Description |
| --- | --- | --- |
| `enable` | `false` | Turn the extension on |
| `package` | this flake's package | Package to install from |
| `components` | `[ ]` | Add-ons to install (see below) |
| `wallbashDir` | `"always"` | `"always"` applies the template for every wallpaper, `"theme"` only when the active theme asks |
| `installApps` | `true` | Also install the apps your components need |

### Components

| Component | What you get |
| --- | --- |
| `retro-shader` | Retro Hyprland screen shader |
| `btop` | btop wallbash template and script |
| `k9s` | k9s wallbash template |
| `zenquotes` | zenquotes script |
| `opentabletdriver` | Waybar module and script |
| `showmethekey` | Waybar module and script |

Waybar modules are installed as files only. Add them to your Waybar config yourself.

The package is also available as `packages.<system>.default` and `overlays.default`.

## Development

```sh
nix build            # build into ./result
nix develop          # dev shell (or `direnv allow`)
tack update src      # move to upstream's newest commit, then commit the lock
```

## License

The upstream source is not copied here. It is downloaded at the revision pinned in `.tack/pins.lock.json` and packaged by Nix. Upstream's own license applies to it.

## Contributing

1. Fork this repository.
2. Create a branch and make your change in your fork.
3. Open a pull request against this repository.

<p align="center">
  <a href="https://github.com/Hydenix/hub/graphs/contributors"><img alt="contributors" src="https://shieldcn.dev/contributors/Hydenix/hub.svg?mode=dark" /></a>
</p>
