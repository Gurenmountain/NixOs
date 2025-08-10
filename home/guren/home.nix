{ config, pkgs, ... }:

let
  cfgPath = ./config;
in {
  home.username = "guren";
  home.homeDirectory = "/home/guren";
  home.stateVersion = "25.05";

  programs.home-manager.enable = true;
  programs.zsh.enable = true;


  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    noto-fonts
    noto-fonts-emoji
    pkgs.nerd-fonts.fira-code
    # или другой шрифт:
    # pkgs.nerd-fonts.jetbrains-mono
  ];

  # Kitty
  programs.kitty = {
    enable = false;
    font.name = "JetBrainsMono Nerd Font";
  };
  home.file.".config/kitty/kitty.conf".source = "${cfgPath}/kitty/kitty.conf";

  # Waybar
  home.file = {
  ".config/waybar/config" = {
    source = ./config/waybar/config;
  };
  ".config/waybar/style.css" = {
    source = ./config/waybar/style.css;
  };
  };

programs.waybar.enable = true;


  # Hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    extraConfig = builtins.readFile "${cfgPath}/hypr/hyprland.conf";
  };

}
