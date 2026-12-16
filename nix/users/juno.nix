{ pkgs, ... }: {
  nixpkgs.config.allowUnfree = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  time.timeZone = "America/Mazatlan";
  i18n.defaultLocale = "en_US.UTF-8";
  services.printing.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
      Policy = {
        AutoEnable = true;
      };
    };
  };

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users."juno" = {
    isNormalUser = true;
    description = "juno";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
    packages = with pkgs; [
      librewolf
      ungoogled-chromium
      qbittorrent-enhanced
      chafa # Something depends of this, can't remember
      btop
      yazi
      keepassxc
      gnome-disk-utility
      gnumeric
      kdePackages.ark
      rar
      zathura
      krita
      foliate
      calibre
      nicotine-plus
      tauon
      amberol
      opencode
      pi-coding-agent
      # antigravity-ide
      geogebra6
      aria2
      yt-dlp
      ffmpeg
    ];
  };

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    nssmdns
    fastfetch
    xdelta
    pciutils
    gzip
    p7zip
    file
    hyfetch
    freshfetch
    ipfetch
    #langs
    typescript
    gcc
    # openjdk
    zulu25
    bun
    nodejs
    pnpm
    python3
    postgresql
    cmake
    mpv
    net-tools
    # terminals
    ghostty
    alacritty
    kitty
    kitty-img
    kitty-themes
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.droid-sans-mono
    nerd-fonts.fira-code
    nerd-fonts.iosevka
    nerd-fonts.iosevka-term
    nerd-fonts.jetbrains-mono
    nerd-fonts.lekton
    nerd-fonts.mononoki
    nerd-fonts.terminess-ttf
  ];

  programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    # The SSH agent is provided by gcr-ssh-agent (via gnome-keyring).
  };

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "prohibit-password";
      PasswordAuthentication = false;
      AllowUsers = [ "juno" ];
    };
  };

  virtualisation.docker.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.settings.accept-flake-config = false;
}
