{ inputs , pkgs , lib , vars , config , ... }:
let

  wrappedNoctalia = inputs.wrapper-modules.wrappers.noctalia-shell.wrap {
    inherit pkgs;
    settings = (builtins.fromJSON
                  (builtins.readFile ./noctalia.json)).settings;
  };

  wrappedNiri = inputs.wrapper-modules.wrappers.niri.wrap {
    inherit pkgs;
    settings = {

      spawn-at-startup = [
        [ "${wrappedNoctalia}/bin/noctalia-shell" ]
        [ 
          "bash"
          "-c"
          "sleep 2 && ${lib.getExe wrappedNoctalia} ipc call lockScreen lock || true" 
        ]
        [ "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1" ]
      ];
      
      prefer-no-csd = {};
      input = {
        keyboard = {
          xkb = {
            layout = "us,il";
            options = "grp:alt_shift_toggle";
          };
        };
        touchpad = {
          tap = {};
          natural-scroll = {};
        };
      };

      window-rule = {
        open-maximized = false;
        draw-border-with-background = false;
      };

      layout.focus-ring = {
        width = 3;
        active-color = "#b708d6";
      };

      binds = {
        "Mod+W".spawn-sh = lib.getExe pkgs.alacritty;
        "Mod+E".spawn-sh = lib.getExe inputs.helium.packages."x86_64-linux".default;
        "Mod+R".spawn-sh = lib.getExe pkgs.nautilus;
        "Mod+Z".toggle-overview = {};
        "Mod+Q".close-window = {};
        "Mod+F".maximize-column = {};
        "Mod+Shift+F".fullscreen-window = {};
        "Mod+Ctrl+S".spawn-sh = lib.getExe (pkgs.writeShellApplication {
          name = "screenshot";
          text = ''
            ${lib.getExe pkgs.grim} -g "$(${lib.getExe pkgs.slurp} -w 0)" - \
            | ${pkgs.wl-clipboard}/bin/wl-copy
          '';
        });
        "Mod+Shift+S".spawn-sh = lib.getExe (pkgs.writeShellApplication {
          name = "screenshot";
          text = ''
            ${lib.getExe pkgs.grim} -g "$(${lib.getExe pkgs.slurp} -w 0)"
          '';
        });
        "Mod+C".spawn-sh = "${lib.getExe wrappedNoctalia} ipc call plugin:clipboard toggle";
        "Mod+A".spawn-sh = "${lib.getExe wrappedNoctalia} ipc call launcher toggle";
        "Mod+D".spawn-sh = "${lib.getExe wrappedNoctalia} ipc call controlCenter toggle";
        "Mod+Escape".spawn-sh = "${lib.getExe wrappedNoctalia} ipc call sessionMenu toggle";
        "Mod+S".spawn-sh = "${lib.getExe wrappedNoctalia} ipc call settings toggle";

        "XF86AudioRaiseVolume".spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0";
        "XF86AudioLowerVolume".spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-";
        "XF86AudioMute".spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "XF86AudioMicMute".spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

        "XF86AudioPlay".spawn-sh = "playerctl play-pause";
        "XF86AudioStop".spawn-sh = "playerctl stop";
        "XF86AudioPrev".spawn-sh = "playerctl previous";
        "XF86AudioNext".spawn-sh = "playerctl next";

        "XF86MonBrightnessUp".spawn = [
          "brightnessctl"
          "--class=backlight"
          "set"
          "+5%"
        ];
        "XF86MonBrightnessDown".spawn = [
          "brightnessctl"
          "--class=backlight"
          "set"
          "5%-"
        ];
        "Mod+Left".focus-column-left = {};
        "Mod+Down".focus-window-down = {};
        "Mod+Up".focus-window-up = {};
        "Mod+Right".focus-column-right = {};
        "Mod+H".focus-column-left = {};
        "Mod+J".focus-window-down = {};
        "Mod+K".focus-window-up = {};
        "Mod+L".focus-column-right = {};

        "Mod+Shift+Left".move-column-left = {};
        "Mod+Shift+Down".move-window-down = {};
        "Mod+Shift+Up".move-window-up = {};
        "Mod+Shift+Right".move-column-right = {};
        "Mod+Shift+H".move-column-left = {};
        "Mod+Shift+J".move-window-down = {};
        "Mod+Shift+K".move-window-up = {};
        "Mod+Shift+L".move-column-right = {};

        "Mod+Home".focus-column-first = {};
        "Mod+End".focus-column-last = {};
        "Mod+Shift+Home".move-column-to-first = {};
        "Mod+Shift+End".move-column-to-last = {};

        "Mod+Ctrl+J".focus-workspace-down = {};
        "Mod+Ctrl+K".focus-workspace-up = {};
        "Mod+Ctrl+Down".focus-workspace-down = {};
        "Mod+Ctrl+Up".focus-workspace-up = {};

        "Mod+Ctrl+Shift+J".move-window-to-workspace-down = {};
        "Mod+Ctrl+Shift+K".move-window-to-workspace-up = {};
        "Mod+Ctrl+Shift+Down".move-window-to-workspace-down = {};
        "Mod+Ctrl+Shift+Up".move-window-to-workspace-up = {};
      };


    };


  };
in  {

  programs.niri = {
    enable = true;
    package = wrappedNiri;
  };

  security.polkit.enable = true;

  environment.systemPackages = [ pkgs.wl-clipboard ];


  services.displayManager = {
    sddm = {
      enable = true;
      wayland.enable = true;
    };

    autoLogin = {
      enable = true;
	    user = vars.user;
    };
  };


  environment.sessionVariables.NIXOS_OZONE_WL = "1";  


}
