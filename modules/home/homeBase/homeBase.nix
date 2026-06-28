{ inputs , vars , ... }: {

  home.username = vars.user;
  home.homeDirectory = "/home/${vars.user}";


  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

}
