{ inputs , pkgs , ... }: {

  imports = [
    inputs.zen-browser.homeModules.twilight
  ];


  programs.zen-browser = {
    enable = true;
    # setAsDefault = true;
    policies = {
      AutofillAddressEnabled = true;
      AutofillCreditCardEnabled = false;
      DisableAppUpdate = true;
      DisableFeedbackCommands = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableTelemetry = true;
      DontCheckDefaultBrowser = true;
      NoDefaultBookmarks = true;
      OfferToSaveLogins = false;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };
      DefaultDownloadDirectory = "\${home}/Downloads/browserDownloads";
    };
  };




}
