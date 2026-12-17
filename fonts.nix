{ config, pkgs, ... }:

{
  fonts.enableDefaultPackages = true;

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    liberation_ttf
    dejavu_fonts
    ubuntu-classic
    roboto
    open-sans
    lato
    source-sans-pro
    inter
    
    fira-code
    fira-code-symbols
    jetbrains-mono
    cascadia-code
    hack-font
    iosevka
    meslo-lgs-nf
   
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    nerd-fonts.hack
    nerd-fonts.iosevka
    nerd-fonts.meslo-lg
  ];

  i18n.supportedLocales = [
    "ru_RU.UTF-8/UTF-8"
    "en_US.UTF-8/UTF-8"
  ];

  environment.sessionVariables = {
    LANG = "ru_RU.UTF-8";
    LC_ALL = "ru_RU.UTF-8";
  };
}