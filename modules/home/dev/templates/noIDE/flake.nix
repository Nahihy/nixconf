{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    import-tree.url = "github:vic/import-tree";
  };


  outputs = inputs: let
    pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;

    loadedPkgs = file: import file { inherit pkgs; };
    loadedPkgFiles = builtins.readDir ./flakeAssets/pkgs;
    shellPkgs = builtins.concatLists (
      map (f: loadedPkgs ./flakeAssets/pkgs/${f})
          (builtins.filter (f: loadedPkgFiles.${f} == "regular")
                           (builtins.attrNames loadedPkgFiles))    
    );

  in {
    devShells.x86_64-linux.default = pkgs.mkShell {
      packages = shellPkgs;

      shellHook = ''
        PS1='\[\e[38;5;141;1m\][\[\e[38;5;111m\]dev-shell\[\e[38;5;112m\]@\[\e[38;5;111m\]noIDE\[\e[38;5;112m\]:\[\e[38;5;219m\]\w\[\e[38;5;141m\]]\[\e[38;5;177m\]\\$\[\e[0m\] '

      '';

    };
  };
}
