{ inputs , pkgs , vars , currConf , ... }: let
    neovim = inputs.nvf.lib.neovimConfiguration {
    inherit pkgs;
    modules = [
      { _module.args = { nvf = inputs.nvf; inherit vars currConf; }; }
      ./templates/nvim/modules/base.nix
      ./mainConfOnly/root.nix
    ];
  };
in {


  home.packages = [ neovim.neovim ];

}
