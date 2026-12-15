{ pkgs, inputs, ... }: {
  imports = [
    inputs.umbriel.nixosModules.default
    inputs.noctalia.nixosModules.default
    inputs.noctalia-greeter.nixosModules.default
    inputs.luciole.nixosModules.default
  ];

  # Optional DDC/CI backend for Noctalia's external-monitor brightness control.
  environment.systemPackages = [
    pkgs.ddcutil
    pkgs.jq
  ];

  security.polkit.enable = true;

  # Enable Noctalia's built-in polkit agent through its system defaults.
  environment.etc."xdg/noctalia/10-polkit.toml".text = ''
    [shell]
    polkit_agent = true
  '';

  services.tuned.enable = true;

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
  services.gvfs.enable = true;
}
