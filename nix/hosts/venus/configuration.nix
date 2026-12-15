{ pkgs, ... }: {
  imports = [
    ./hardware-configuration.nix
    ../../users/juno.nix
    ../../features/fish-shell.nix
    ../../features/games.nix
    ../../features/editors.nix
    ../../features/firefox.nix
    ../../features/desktop.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "venus";
  networking.networkmanager.enable = true;

  # Plasma 6
  # services.displayManager.sddm.enable = true;
  # services.desktopManager.plasma6.enable = true;
  # programs.kdeconnect.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  services.xserver.videoDrivers = [ "modesetting" ];
  hardware.graphics = {
    enable32Bit = true;
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver # VA-API (iHD) userspace
      vpl-gpu-rt # oneVPL (QSV) runtime
      intel-compute-runtime # OpenCL (NEO) + Level Zero for Arc/Xe
    ];
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD"; # Prefer the modern iHD backend
  };

  environment.systemPackages = with pkgs; [
    # proton-vpn
    libcamera
    libcamera-qcam
    xclip

    supabase-cli
    wine64
    hamster
    nvtopPackages.intel

    vesktop
  ];
}
