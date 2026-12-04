{
  pkgs,
  lib,
  ...
}: {
  # imports = [];
  home-manager.users.hugo.imports = [./home.nix];

  # Enable LLDP through lldpd and lldpcli (e.g. `sudo lldpcli show neighbors`)
  services.lldpd.enable = true;

  # services.falcon-sensor = {
  #   # enable = true;
  #   cid = "DFAA6C831FC74D22A4A6456C6ED35A87-16";
  # };

  hyprland-variables = {
    autostart = [
      {
        cmd = "teams-for-linux";
        workspace = "4";
        class = "teams-for-linux";
      }
      {
        cmd = "slack";
        workspace = "4";
      }
    ];
  };
}
