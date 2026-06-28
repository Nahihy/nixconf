{ pkgs , vars , ... }: {

  home.packages = with pkgs; [
    adwaita-icon-theme
    gnomeExtensions.extension-list
    gnomeExtensions.logo-menu
    gnomeExtensions.user-themes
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

  dconf.settings = {
    "org/gnome/shell" = {
      enabled-extensions = with pkgs.gnomeExtensions; [
        user-themes.extensionUuid
        extension-list.extensionUuid
        logo-menu.extensionUuid
      ];

    };
    "org/gnome/desktop/background" = {
      picture-uri = "file://${vars.sourceRoot}/themes/wallpapers/nix-bright.png";
      picture-uri-dark = "file://${vars.sourceRoot}/themes/wallpapers/nix-dark.png";
    };
    "org/gnome/desktop/interface" = {
      color-theme = "prefer-dark";
    };
    "org/gnome/shell/extensions/user-theme" = {
      name = "Default";
    };

  };

}