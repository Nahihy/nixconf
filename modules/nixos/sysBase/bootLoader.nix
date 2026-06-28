{ vars , ... }: {

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    useOSProber = vars.useOSProber; 
    device = "nodev"; 
    efiInstallAsRemovable = true;
    extraEntries = ''
      menuentry "Reboot" {
        reboot
      }
      menuentry "Poweroff" {
        halt
      }
      menuentry 'UEFI Firmware Settings' --class uefi --class devicetree -- class firmware {
        fwsetup
      }
    '';
    };

}