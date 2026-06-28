{ inputs , lib, pkgs , vars , ... }: {

  home.activation.copyWallpapers = lib.hm.dag.entryAfter ["writeBoundary"] ''
    run rm -rf $HOME/.config/wallpapers
    run cp -r ${vars.sourceRoot + "/modules/home/hyprland/wallpapers"} $HOME/.config/wallpapers
    run chmod -R u+w $HOME/.config/wallpapers
  '';


  home.packages = with pkgs; [ 
    adwaita-icon-theme
    polkit_gnome
  ]; 


  gtk = {
    enable = true;
    theme = {
      name =  "adw-gtk3";
    };
    iconTheme = {
      name = "Adwaita";
    };
  };

}
