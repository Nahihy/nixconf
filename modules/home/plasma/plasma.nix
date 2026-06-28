{ inputs , pkgs , vars , ... }: 
let
  tempVirtDesk = pkgs.stdenvNoCC.mkDerivation {
  pname = "kwin-temporary-virtual-desktops";
  version = "0-unstable";
  src = inputs.kwin-temporary-virtual-desktops;
  installPhase = ''
    mkdir -p $out/share/kwin/scripts/temporary-virtual-desktops
    cp -r . $out/share/kwin/scripts/temporary-virtual-desktops/
  '';
  };
  fullOpacityFS = pkgs.stdenvNoCC.mkDerivation {
  pname = "kwin-fullscreenopacity";
  version = "0-unstable";
  src = inputs.kwin-fullscreenopacity;
  installPhase = ''
    mkdir -p $out/share/kwin/scripts/FullOpacityFS
    cp -r FullOpacityFS/* $out/share/kwin/scripts/FullOpacityFS/
  '';
  };
  nixconfTheme = pkgs.stdenvNoCC.mkDerivation {
    pname = "nixconfTheme";
    version = "1.0";
    src = ./nixconfTheme;
    dontBuild = true;
    installPhase = ''
      mkdir -p $out/share/plasma/look-and-feel/nixconfTheme
      cp -r . $out/share/plasma/look-and-feel/nixconfTheme/
    '';
  };

  sweetKde = pkgs.stdenvNoCC.mkDerivation {
    pname = "sweet-kde";
    version = "0-unstable";
    src = inputs.sweet-kde-theme;
    installPhase = ''
      mkdir -p $out/share/plasma/desktoptheme/Sweet
      cp -r kde/look-and-feel $out/share/plasma/desktoptheme/Sweet/

      mkdir -p $out/share/color-schemes
      cp kde/colorschemes/Sweet.colors $out/share/color-schemes/
    '';
  };

  layanKde = pkgs.stdenvNoCC.mkDerivation {
    pname = "layan-kde";
    version = "0-unstable";
    src = inputs.layan-kde-theme;
    installPhase = ''
      mkdir -p $out/share/aurorae/themes
      cp -r aurorae/themes/Layan $out/share/aurorae/themes/
    '';
  };
in {


  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
  ];

  xdg.configFile."autostart/com.mitchellh.ghostty.desktop" = {
    text = ''
      [Desktop Entry]
      Actions=new-window;
      Categories=System;TerminalEmulator;
      Comment[${vars.defaultLocal}]=A terminal emulator
      Comment=A terminal emulator
      DBusActivatable=true
      Exec=${pkgs.ghostty}/bin/ghostty --gtk-single-instance=true --initial-window=false
      GenericName[${vars.defaultLocal}]=
      GenericName=
      Icon=com.mitchellh.ghostty
      Keywords=terminal;tty;pty;
      MimeType=
      Name[${vars.defaultLocal}]=Ghostty
      Name=Ghostty
      Path=
      StartupNotify=true
      StartupWMClass=com.mitchellh.ghostty
      Terminal=false
      TerminalOptions=
      TryExec=${pkgs.ghostty}/bin/ghostty
      Type=Application
      Version=1.0
      X-GNOME-UsesNotifications=true
      X-KDE-Shortcuts=Ctrl+Alt+T
      X-KDE-SubstituteUID=false
      X-KDE-Username=
      X-TerminalArgAppId=--class=
      X-TerminalArgDir=--working-directory=
      X-TerminalArgExec=-e
      X-TerminalArgHold=--wait-after-command
      X-TerminalArgTitle=--title=

      [Desktop Action new-window]
      Exec=${pkgs.ghostty}/bin/ghostty --gtk-single-instance=true
      Name=New Window
    '';
  };

  home.packages = [ 
    pkgs.kdePackages.krohnkite
    tempVirtDesk
    pkgs.kwin-script-geometry-change
    nixconfTheme
    sweetKde
    layanKde
    pkgs.tela-icon-theme   
    fullOpacityFS
  ];

  programs.plasma = {
    enable = true;

    startup.startupScript."apply-theme-layout" = {
      text = ''
        _sentinel="$HOME/.local/share/.nixconfTheme-layout-applied"
        if [ ! -f "$_sentinel" ]; then
          ${pkgs.kdePackages.plasma-workspace}/bin/plasma-apply-lookandfeel \
            --apply nixconfTheme --resetLayout
          touch "$_sentinel"
        fi
      '';
    };

    workspace = {
      wallpaper = "${./wallpapers/pixel-earth.png}";
      lookAndFeel = "nixconfTheme";
    };
    
    kscreenlocker.appearance.wallpaper = "${./wallpapers/pixel-earth.png}";

    hotkeys.commands = {
      launch-alacritty = {
        name = "Launch alacritty";
        key = "Meta+W";
        command = "alacritty";
      };
      launch-helium = {
        name = "Launch helium";
        key = "Meta+E";
        command = "helium";
      };
      launch-dolphin = {
        name = "Launch dolphin";
        key = "Meta+R";
        command = "dolphin";
      };
    };

    configFile = {
      "kglobalshortcutsrc" = {

        "services/org.kde.krunner.desktop" = {
          "_launch" = {
            value = "Meta+Space\tSearch";
            immutable = true;
          };
        };

        "kwin" = {
          "Window Close" = {
            value = "Meta+Q,Meta+Q,Close Window";
            immutable = true;
          };
          "Overview" = {
            value = "Meta+Z,Meta+Z,Toggle Overview";
            immutable = true;
          };
          "Switch Window Left" = {
            value = "Meta+Left,Meta+Left,Switch Window Left";
            immutable = true;
          };
          "Switch Window Right" = {
            value = "Meta+Right,Meta+Right,Switch Window Right";
            immutable = true;
          };
          "Switch Window Up" = {
            value = "Meta+Up,Meta+Up,Switch Window Up";
            immutable = true;
          };
          "Switch Window Down" = {
            value = "Meta+Down,Meta+Down,Switch Window Down";
            immutable = true;
          };
          "KrohnkiteShiftLeft" = {
            value = "Meta+Shift+Left,none,Krohnkite: Move Left";
            immutable = true;
          };
          "KrohnkiteShiftRight" = {
            value = "Meta+Shift+Right,none,Krohnkite: Move Right";
            immutable = true;
          };
          "KrohnkiteShiftUp" = {
            value = "Meta+Shift+Up,none,Krohnkite: Move Up/Prev";
            immutable = true;
          };
          "KrohnkiteShiftDown" = {
            value = "Meta+Shift+Down,none,Krohnkite: Move Down/Next";
            immutable= true;
          };
          "Window Fullscreen" = {
            value = "Meta+Shift+F,,Make Window Fullscreen";
            immutable = true;
          };
        };

        "KDE Keyboard Layout Switcher" = {
          "Switch to Next Keyboard Layout" = {
            value = "Alt+Shift,Meta+Alt+K,";
            immutable = true;
          };
        };

        "ksmserver" = {
          "Log Out" = {
            value = "Meta+Esc,Meta+Esc,Show Logout Screen";
            immutable = true;
          };
        };

      };
      "kwinrc" = {
        "Plugins" = {
          "krohnkiteEnabled" = {
            value = true;
            immutable = true;
          };
          "magiclampEnabled" = {
            value = true;
            immutable = true;
          };
          "squashEnabled" = {
            value = false;
            immutable = true;
          };
          "temporary-virtual-desktopsEnabled" = {
            value = true;
            immutable = true;
          };
          "kwin4_effect_geometry_changeEnabled" = {
            value = true;
            immutable = true;
          };
          "FullOpacityFSEnabled" = {
            value = true;
            immutable = true;
          };
        };



        "Script-krohnkite" = {
          "noTileBorder" = {
            value = true;
            immutable = true;
          };   
          "binaryTreeLayoutOrder" = {
            value = 1;
            immutable = true;
          };
          "monocleMaximize" = {
            value = false;
            immutable = true;
          };
          "screenGapBetween" = {
            value = 10;
            immutable = true;
          };
          "screenGapBottom" = {
            value = 10;
            immutable = true;
          };
          "screenGapLeft" = {
            value = 10;
            immutable = true;
          };
          "screenGapRight" = {
            value = 10;
            immutable = true;
          };
          "screenGapTop" = {
            value = 10;
            immutable = true;
          };
          "tileLayoutOrder" = {
            value = 2;
            immutable = true;
          };
          "cascadeLayoutOrder" = {
            value = 0;
            immutable = true;
          };
          "columnsLayoutOrder" = {
            value = 0;
            immutable = true;
          };
          "floatingLayoutOrder" = {
            value = 12;
            immutable = true;
          };
          "monocleLayoutOrder" = {
            value = 0;
            immutable = true;
          };
          "quarterLayoutOrder" = {
            value = 0;
            immutable = true;
          };
          "spiralLayoutOrder" = {
            value = 0;
            immutable = true;
          };
          "spreadLayoutOrder" = {
            value = 0;
            immutable = true;
          };
          "stackedLayoutOrder" = {
            value = 0;
            immutable = true;
          };
          "stairLayoutOrder" = {
            value = 0;
            immutable = true;
          };
          "threeColumnLayoutOrder" = {
            value = 0;
            immutable = true;
          };
        };

        "Script-temporary-virtual-desktops" = {
          "keepFirst" = {
            value = true;
            immutable = true;
          };
          "oneSpare" = {
            value = true;
            immutable = true;
          };
        };

      };

      "kwinrulesrc" = {

        "General" = {
          "count"= {
            value = 1;
            immutable = true;
          };
          "rules" = {
            value = "eebe58ab-f22c-4226-8470-46d115b56d1a";
            immutable = true;
          };
        };

        "eebe58ab-f22c-4226-8470-46d115b56d1a" = {
          "Description" = {
            value = "transparency for windows";
            immutable = true;
          };
          "opacityactive" = {
            value = 93;
            immutable = true;
          };
          "opacityactiverule" = {
            value = 2;
            immutable = true;
          };
          "opacityinactive" = {
            value = 80;
            immutable = true;
          };
          "opacityinactiverule" = {
            value = 2;
            immutable = true;
          };
          "types" = {
            value = "153";
            immutable = true;
          };
        };


      };

    };
    

  };


}
