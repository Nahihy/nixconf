{ self , inputs , config , pkgs , vars , ... }: {

  imports =
    [
      (vars.sourceRoot + /hardware-configuration.nix)
    ];



  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
  };

  networking.hostName = vars.hostName;
  networking.networkmanager.wifi.powersave = false;

  networking.networkmanager.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;
  nix.settings.experimental-features = ["nix-command" "flakes"];


  services.xserver.xkb = {
    layout = vars.keyboardLayout;
    variant = "";
  };

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;

  system.stateVersion = "25.11";

}

