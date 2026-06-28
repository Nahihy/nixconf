{ pkgs , vars , lib , currConf , ... }:
let

  wl-copy-wrapper = pkgs.writeShellScript "wl-copy-wrapper" ''
    if [ "$EUID" -eq 0 ]; then
      export WAYLAND_DISPLAY=${if currConf != "plasma" then "wayland-1" else "wayland-0"}
      export XDG_RUNTIME_DIR=/run/user/${toString vars.uid}
      exec su -c "wl-copy $*" ${vars.user}
    else
      exec wl-copy "$@"
    fi
  '';

  wl-paste-wrapper = pkgs.writeShellScript "wl-paste-wrapper" ''
    if [ "$EUID" -eq 0 ]; then
      export WAYLAND_DISPLAY=${if currConf != "plasma" then "wayland-1" else "wayland-0"}
      export XDG_RUNTIME_DIR=/run/user/${toString vars.uid}
      exec su -c "wl-paste $*" ${vars.user}
    else
      exec wl-paste "$@"
    fi
  '';
in {

  vim = {

    luaConfigPost = ''
      vim.g.clipboard = {
        name = "wl-clipboard",
        copy = {
          ["+"] = {"${wl-copy-wrapper}"},
          ["*"] = {"${wl-copy-wrapper}"},
        },
        paste = {
          ["+"] = {"${wl-paste-wrapper}", "--no-newline"},
          ["*"] = {"${wl-paste-wrapper}", "--no-newline"},
        },
        cache_enabled = true,
      }
    '';


    terminal.toggleterm.setupOpts.shell = lib.mkForce ("bash -c 'if [ \"$EUID\" -eq 0 ]; then su -s /run/current-system/sw/bin/zsh ${vars.user}; else /run/current-system/sw/bin/zsh; fi'");
  };

}
