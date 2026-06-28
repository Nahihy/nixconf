{ pkgs , currConf , vars , ... }: {

  home.packages = with pkgs; [ 
    zsh-powerlevel10k
    fd
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;
    initContent = ''
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
      source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme

      if [ -n "${pkgs.fzf}/bin/fzf-share" ]; then
        source "$(fzf-share)/completion.zsh"
        source "$(fzf-share)/key-bindings.zsh"
      fi

      source ${./catppuccin_mocha-zsh-syntax-highlighting.zsh}

      function flakeTempInit() {
        nix flake init -t ${vars.flakeDir}/devShellTemplates#$1
      }

      function rebuild() {
        if [[ $# -eq 2 ]]; then
          sudo nixos-rebuild $1 --flake ${vars.flakeDir}#$2
        elif [[ $# -eq 1 ]]; then 
          sudo nixos-rebuild switch --flake ${vars.flakeDir}#$1
        else 
          sudo nixos-rebuild switch --flake ${vars.flakeDir}#${currConf}
        fi
      }

      function mkdircd() {
        mkdir $1 && cd $1
      }

      bindkey '^@' autosuggest-accept
      
    '';

    plugins = [
      {
        name = "zsh-autosuggestions";
        src = pkgs.zsh-autosuggestions;
        file = "share/zsh-autosuggestions/zsh-autosuggestions.zsh";
      }
      {
        name = "zsh-completions";
        src = pkgs.zsh-completions;
        file = "share/zsh/site-functions";
      }
    ];


  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  home.file.".p10k.zsh" = {
    source = ./.p10k.zsh;
    force = true;
  };
}
