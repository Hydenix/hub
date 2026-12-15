{ self, ... }:
let
  module =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.hydenix.extensions.hub;
      allowUnfree = pkgs.config.allowUnfree or false;
      base = "${cfg.package}/share/hyde-hub";
      has = c: builtins.elem c cfg.components;
    in
    {
      options.hydenix.extensions.hub = {
        enable = lib.mkEnableOption "HyDE hub: optional shaders, btop, waybar modules, k9s and zenquotes";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
          defaultText = lib.literalExpression "hydenix-hub.packages.\${system}.default";
          description = "The package to install from.";
        };
        wallbashDir = lib.mkOption {
          type = lib.types.enum [
            "always"
            "theme"
          ];
          default = "always";
          description = ''
            Which wallbash directory the template goes into:
            "always" is applied for every wallpaper, "theme" only when the active theme asks for it.
          '';
        };
        installApps = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Also install the application(s) this extension themes (unfree ones only when allowUnfree is set).";
        };
        components = lib.mkOption {
          type = lib.types.listOf (
            lib.types.enum [
              "retro-shader"
              "btop"
              "opentabletdriver"
              "showmethekey"
              "k9s"
              "zenquotes"
            ]
          );
          default = [ ];
          description = "Which add-ons to install.";
        };
      };

      config = lib.mkIf cfg.enable {
        # Only the packages of the components you picked.
        home.packages = lib.optionals cfg.installApps (
          lib.concatMap (c: lib.optional (has c) pkgs.${c}) [
            "btop"
            "k9s"
            "showmethekey"
            "opentabletdriver"
          ]
        );
        xdg.configFile = lib.mkMerge [
          (lib.mkIf (has "retro-shader") {
            "hypr/shaders/retro.frag".source = "${base}/retro-shader/.config/hypr/shaders/retro.frag";
          })
          (lib.mkIf (has "btop") {
            "hyde/wallbash/always/btop.dcol".source = "${base}/btop/.config/hyde/wallbash/always/btop.dcol";
            "hyde/wallbash/scripts/btop.sh".source = "${base}/btop/.config/hyde/wallbash/scripts/btop.sh";
          })
          (lib.mkIf (has "opentabletdriver") {
            "waybar/modules/opentabletdriver.jsonc".source =
              "${base}/opentabletdriver/.config/waybar/modules/opentabletdriver.jsonc";
            "waybar/scripts/opentabletdriver.py".source =
              "${base}/opentabletdriver/.config/waybar/scripts/opentabletdriver.py";
          })
          (lib.mkIf (has "showmethekey") {
            "waybar/modules/showmethekey.jsonc".source =
              "${base}/showmethekey/.config/waybar/modules/showmethekey.jsonc";
            "waybar/scripts/showmethekey.py".source =
              "${base}/showmethekey/.config/waybar/scripts/showmethekey.py";
          })
          (lib.mkIf (has "k9s") {
            "hyde/wallbash/${cfg.wallbashDir}/k9s.dcol".source = "${cfg.package}/share/hyde/wallbash/k9s.dcol";
          })
          (lib.mkIf (has "zenquotes") {
            "hyde/scripts/zenquotes.py".source = "${cfg.package}/share/hyde/scripts/zenquotes.py";
          })
        ];
      };
    };
in
{
  flake = {
    modules.homeManager.hub = module;
    homeModules.default = module;
  };
}
