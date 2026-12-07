{
  pkgs,
  inputs,
  lib,
  config,
  ...
}: {
  services.tailscale = {
    enable = true;
  };

  # Orca mobile remote
  networking.firewall.allowedTCPPorts = [6768];

  home-manager.users.hugo = {config, ...}: {
    programs = {
      claude-code = {
        enable = true;
        # New in HM 26.11 (TODO: remove when upgrading)
        configDir = "${config.xdg.configHome}/claude";
      };

      opencode = {
        enable = true;
        package = pkgs.llm-agents.opencode;
        # Copy our declarative custom settings in other files, imported with env vars, so the original
        # config files stay writable & managed by opencode. Our settings take precedence though.
        mutableSettings = true;
        settings = {
          plugins = ["oh-my-opencode-slim@latest"];
        };
        cli = {
          debug = {
            turn_tokens = "verbose";
          };
          session = {
            thinking = "show";
            grouping = "none";
            tps = true;
            permissions = "prompt";
            verbosity = "high";
          };
        };
      };
    };

    home.packages = with pkgs; [
      # TODO: install desktop only on the desktop profile
      llm-agents.claude-desktop

      llm-agents.orca
      # Required to be in path by claude-desktop for the Discord integration
      bun

      claude-monitor
    ];
  };
}
