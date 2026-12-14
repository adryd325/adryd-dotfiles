{ lib, ... }: {
  time.timeZone = lib.mkDefault "America/Toronto";

  i18n = {
    defaultLocale = lib.mkDefault "en_CA.UTF-8";

    extraLocaleSettings = {
      # TODO
    };

    extraLocales = lib.mkDefault [
      "en_US.UTF-8/UTF-8"
      "en_CA.UTF-8/UTF-8"
    ];
  };
}
