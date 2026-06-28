{ vars , ... }: {

  time.timeZone = vars.timeZone;

  i18n.defaultLocale = vars.defaultLocal;

  i18n.extraLocaleSettings = {
    LC_ADDRESS = vars.defaultLocal;
    LC_IDENTIFICATION = vars.defaultLocal;
    LC_MEASUREMENT = vars.defaultLocal;
    LC_MONETARY = vars.defaultLocal;
    LC_NAME = vars.defaultLocal;
    LC_NUMERIC = vars.defaultLocal;
    LC_PAPER = vars.defaultLocal;
    LC_TELEPHONE = vars.defaultLocal;
    LC_TIME = vars.defaultLocal;
  };

}