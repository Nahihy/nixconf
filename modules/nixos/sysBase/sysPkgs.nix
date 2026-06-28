{ pkgs , ... }: {

  nixpkgs.config.allowUnfree = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
    };
  };
  services.blueman.enable = true;

  programs.firefox.enable = true;


  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # services.xserver.videoDrivers = [ "nvidia" ];
  # hardware.nvidia.modesetting.enable = true;


  environment.systemPackages = with pkgs; [
    bat
    vim 
    fastfetch
    alejandra
    nixd
    git
    kitty
    tree
  ];

}
