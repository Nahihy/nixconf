{ inputs , vars , pkgs , ... }: {



  security.polkit.enable = true;

  environment.systemPackages = [ pkgs.wl-clipboard ];

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  services.displayManager = {
    sddm = {
      enable = true;
      wayland.enable = true;
    };

    autoLogin = {
      enable = true;
	    user = vars.user;
    };
  };
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  programs.gpu-screen-recorder.enable = true;
  programs.ambxst.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";  

  # services.getty.autologinUser = "${vars.user}";

}
