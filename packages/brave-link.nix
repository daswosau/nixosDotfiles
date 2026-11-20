{ pkgs, ... }:
let
  braveLink = pkgs.writeShellScriptBin "brave-link" ''
    exec /run/current-system/sw/bin/systemd-run --user --collect --no-block --quiet \
      ${pkgs.brave}/bin/brave "$@"
  '';
  braveLinkDesktop = pkgs.makeDesktopItem {
    name = "brave-link";
    desktopName = "Brave (link handler)";
    exec = "${braveLink}/bin/brave-link %U";
    noDisplay = true;
    mimeTypes = [ "text/html" "x-scheme-handler/http" "x-scheme-handler/https" ];
  };
in {
  environment.systemPackages = [ braveLink braveLinkDesktop ];
  xdg.mime.defaultApplications = {
    "x-scheme-handler/http" = "brave-link.desktop";
    "x-scheme-handler/https" = "brave-link.desktop";
    "text/html" = "brave-link.desktop";
  };
}
