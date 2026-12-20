{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}: {
  environment = {
    systemPackages = with pkgs; [
      egl-wayland
      wayland-protocols
      rocmPackages.rocminfo
      rocmPackages.rocm-smi
    ];
    variables = {
      #NVD_BACKEND = "direct";
      #LBVA_DRIVER_NAME = "nvidia";
    };

    sessionVariables = {
      #__GLX_VENDOR_LIBRARY_NAME = "nvidia";
      #GBM_BACKEND = "nvidia-drm";
      #__GL_GSYNC_ALLOWED = "1";
      #__GL_VRR_ALLOWED = "1";
    };
  };

  # Load Nvidia driver for Xorg and Wayland
  #services.xserver.videoDrivers = ["nvidia"]; # or "nvidiaLegacy470", etc.

  hardware = {
    # Enable OpenGL
    graphics = {
      enable = true;
      enable32Bit = true;
    };

    # Old legacy ex. CUDA-like thing but widely compatible
    amdgpu.opencl.enable = true;
  };

  # Add support for ROCm in installed packages
  nixpkgs.config.rocmSupport = true;

  # HIP is ROCm's C++ interface; many programs have the HIP ref hardcoded at /opt/rocm
  # so we can recreate it with a systemd fake tmpfile rule
  systemd.tmpfiles.rules = let
    rocmEnv = pkgs.symlinkJoin {
      name = "rocm-combined";
      paths = with pkgs.rocmPackages; [
        rocblas
        hipblas
        clr
      ];
    };
  in [
    "L+    /opt/rocm   -    -    -     -    ${rocmEnv}"
  ];
}
