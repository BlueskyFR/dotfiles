{pkgs, ...}: {
  # For uv-installed python versions
  environment.localBinInPath = true;

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs.stable; [
      libxcb
      libX11
      libXext
      libXrender
      libGL
      glib
      stdenv.cc.cc.lib

      libSM
      libICE
      libxkbcommon
      fontconfig

      #addDriverRunpath.driverLink
    ];
  };

  home-manager.users.hugo.programs.uv.enable = true;
}
