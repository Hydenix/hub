{
  lib,
  stdenvNoCC,
  src,
  python3,
  bash,
  hyde-hub,
}:
stdenvNoCC.mkDerivation {
  pname = "hyde-hub-pack";
  version = "0-unstable-${lib.substring 0 8 (src.lastModifiedDate or "00000000")}";

  inherit src;

  dontConfigure = true;
  dontBuild = true;

  buildInputs = [ python3 bash ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/hyde-hub $out/share/hyde/wallbash $out/share/hyde/scripts
    cp -r hyprland/shaders/Configs $out/share/hyde-hub/retro-shader
    cp -r wallbash/btop/Configs $out/share/hyde-hub/btop
    cp -r waybar/opentabletdriver/Configs $out/share/hyde-hub/opentabletdriver
    cp -r waybar/showmethekey/Configs $out/share/hyde-hub/showmethekey
    chmod -R u+w $out
    rm -f $out/share/hyde-hub/*/README.md
    # from the hyde-hub repo
    install -Dm644 ${hyde-hub}/k9s/k9s.dcol $out/share/hyde/wallbash/k9s.dcol
    install -Dm755 ${hyde-hub}/zenquotes/zenqoutes.py $out/share/hyde/scripts/zenquotes.py
    sed -i '1s|.*|#!${python3}/bin/python3|' $out/share/hyde/scripts/zenquotes.py
    patchShebangs $out/share/hyde-hub
    runHook postInstall
  '';

  meta = {
    description = "Optional HyDE add-ons from the hub and hyde-hub repos";
    homepage = "https://github.com/HyDE-Project/hub";
    platforms = lib.platforms.all;
  };
}
