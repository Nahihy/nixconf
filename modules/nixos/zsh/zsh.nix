{ pkgs , vars , ... }: {

  programs.zsh.enable = true;

  users.users.${vars.user}.shell = pkgs.zsh;

  programs.fzf.fuzzyCompletion = true;

}