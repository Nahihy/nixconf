{ pkgs ,  ... }: {



  home.packages = [
    (pkgs.writeShellScriptBin "createShell" (builtins.readFile (
      pkgs.replaceVars ./devshellCreator.sh {
        module_dir = "${./.}";
      }
    )))
  ];



}
