{ pkgs , ... }: {

  home.packages = with pkgs; [
    prismlauncher
    nerd-fonts.jetbrains-mono
    gimp
    imagemagick
    lyx
    libreoffice-fresh
    foot
    nautilus
    obs-studio
    obsidian
    vlc
    kdePackages.kdenlive
    yazi
    moonlight-qt
  ];

}
