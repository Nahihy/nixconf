{ pkgs , ... }:
let
  sddm-astronaut = (pkgs.sddm-astronaut.override {
    embeddedTheme = "pixel_sakura_static";
    themeConfig = {
      Background = "Backgrounds/custom-background.png";
      HeaderTextColor = "#c678e7";
    };
  }).overrideAttrs (old: {
    installPhase = old.installPhase + ''
      chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/
      cp ${./pixel-galaxy.png} \
        $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/custom-background.png
    '';
  });
in {
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "sddm-astronaut-theme";
    extraPackages = with pkgs; [
      kdePackages.qtmultimedia
      kdePackages.qtvirtualkeyboard
    ];
  };

  environment.systemPackages = [ sddm-astronaut ];

  services.desktopManager.plasma6.enable = true;



}
