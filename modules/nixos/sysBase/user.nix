{ vars , ... }: {

  users.users.${vars.user} = {
    isNormalUser = true;
    description = vars.userDes;
    uid = vars.uid;
    extraGroups = [ "networkmanager" "wheel" ];
  };

}
