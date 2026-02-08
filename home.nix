<<<<<<< HEAD
{ config, pkgs, lib, ... }:
=======
{
  config,
  pkgs,
  lib,
  ...
}:
>>>>>>> 375dbeb (Add files stripped of sensitive data.)
{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "ntibbitts";
  home.homeDirectory = "/home/ntibbitts";

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
<<<<<<< HEAD
  
=======

>>>>>>> 375dbeb (Add files stripped of sensitive data.)
  #Packages installed to userspace

  home.packages = [
    pkgs.htop
    pkgs.fortune
    pkgs.brave
  ];

<<<<<<< HEAD



=======
>>>>>>> 375dbeb (Add files stripped of sensitive data.)
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "25.05";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
<<<<<<< HEAD
programs.emacs = {
=======
  programs.emacs = {
>>>>>>> 375dbeb (Add files stripped of sensitive data.)
    enable = true;
    extraPackages = epkgs: [
      epkgs.nix-mode
      epkgs.magit
    ];
  };
<<<<<<< HEAD
wayland.windowManager.hyprland.settings = {
=======
  wayland.windowManager.hyprland.settings = {
>>>>>>> 375dbeb (Add files stripped of sensitive data.)
    decoration = {
      shadow_offset = "0 5";
      "col.shadow" = "rgba(00000099)";
    };

    "$mod" = "SUPER";

    bindm = [
      # mouse movements
      "$mod, mouse:272, movewindow"
      "$mod, mouse:273, resizewindow"
      "$mod ALT, mouse:272, resizewindow"
    ];
  };

  services.gpg-agent = {
    enable = true;
    defaultCacheTtl = 1800;
    enableSshSupport = true;
  };
<<<<<<< HEAD
  
}

=======

}
>>>>>>> 375dbeb (Add files stripped of sensitive data.)
