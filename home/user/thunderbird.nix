{
  programs.thunderbird = {
    enable = true;
    policies = {
      ExtensionSettings = {
        "mas@aandrzej.com" = {
          installation_mode = "force_installed";
          install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/minimize-on-startup/addon-988296-latest.xpi";
        };
        "dkim_verifier@pl" = {
          installation_mode = "force_installed";
          install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/dkim-verifier/addon-438634-latest.xpi";
        };
        "admin@justreport.it" = {
          installation_mode = "force_installed";
          install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/just-report-it/addon-987984-latest.xpi";
        };
        "owl@beonex.com" = {
          # Work still uses Exchange 2010 with OWA, no native EWS.
          installation_mode = "force_installed";
          install_url = "https://reviewers.addons.thunderbird.net/thunderbird/downloads/latest/owl-for-exchange/addon-986325-latest.xpi";
        };
        "*" = {
          installation_mode = "blocked";
        };
      };
    };
    profiles.default = {
      isDefault = true;
      settings = {
        "mail.showCondensedAddresses" = false;
        "mailnews.start_page.enabled" = false;
        "mail.receipt.request_return_receipt_on" = true;
        "mail.SpellCheckBeforeSend" = true;
        # 0 = Accept all
        # 1 = Reject 3rd party (Breaks MS Exchange OWA)
        # 2 = Reject all (Breaks Google SSO)
        # 3 = Block all cookies from unvisited sites
        # 4 = Block cross-site tracking cookies
        # 5 = Total cookie protection (Isolates cookies to their sites)
        "network.cookie.cookieBehavior" = 5;
        "privacy.globalprivacycontrol.enabled" = true;

        # Removed telemetry tracking because I want to support thunderbird and they don't use it for sponsored stuff (https://www.mozilla.org/en-US/privacy/thunderbird/)
      };
    };
  };
}
