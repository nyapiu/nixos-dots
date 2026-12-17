{ config, pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    inputs.helium.packages.${pkgs.system}.default
    vscode
    lact
    telegram-desktop
    appimage-run
    fastfetch
    inputs.opencode.packages.${pkgs.stdenv.hostPlatform.system}.default
    discord
  ];

  services.lact.enable = true;
  hardware.amdgpu.overdrive.enable = true;

  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };

  qt = {
    enable = true;
    platformTheme = "kde";
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.git = {
    enable = true;
    config = {
      user.name = "nyapiu";
      user.email = "hvasyak@gmail.com";
    };
  };

  services.flatpak.enable = true;
}
