let
  importAndMerge = dir:
    let
      names = builtins.attrNames (builtins.readDir dir);
      imported = map (f: import (dir + "/${f}")) names;
    in
    builtins.foldl' (a: b: a // b) {} imported;
in
{
  nixos = importAndMerge ./nixos;
  home  = importAndMerge ./home;
}