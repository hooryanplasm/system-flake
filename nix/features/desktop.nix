{ pkgs, inputs, ... }: {
  imports = [
    inputs.umbriel.nixosModules.default
    inputs.noctalia.nixosModules.default
    inputs.noctalia-greeter.nixosModules.default
    inputs.luciole.nixosModules.default
  ];

  # Optional DDC/CI backend for Noctalia's external-monitor brightness control.
  environment.systemPackages = with pkgs; [
    ddcutil
    jq # Calibre?
    gedit
    ristretto
  ];

  security.polkit.enable = true;

  # Enable Noctalia's built-in polkit agent through its system defaults.
  environment.etc."xdg/noctalia/10-polkit.toml".text = ''
    [shell]
    polkit_agent = true
  '';

  services.tuned.enable = true;

  # Niri's NixOS module previously enabled this via mkDefault.
  # It provides the Secret Service for apps and enables gcr-ssh-agent.
  services.gnome.gnome-keyring.enable = true;
  services.gnome.gcr-ssh-agent.enable = true;

  # Point login shells at the GCR SSH agent socket.
  environment.extraInit = ''
    if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
      export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
    fi
  '';

  programs.umbriel.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
    systemd.enable = true;
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      session.default = "umbriel";
      cursor = {
        theme = "Adwaita";
        size = 24;
        path = pkgs.adwaita-icon-theme;
      };
    };
  };

  programs.luciole.enable = true;
  xdg.mime.defaultApplications = {
    "inode/directory" = "dev.noctalia.luciole.desktop";
  };
  services.gvfs.enable = true;
}
