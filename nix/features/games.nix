{ pkgs, ... }: {
  programs.gamemode.enable = true;

  environment.systemPackages = with pkgs; [
    lutris
    bottles
    protonup-qt
    pcsx2
    umu-launcher
    pandora-launcher
    (retroarch.withCores (
      cores: with cores; [
        swanstation # PS1 - modern
        beetle-psx-hw # PS1 - accurate
        snes9x # SNES
        mgba # GBA
        genesis-plus-gx # Genesis
      ]
    ))
  ];
}
