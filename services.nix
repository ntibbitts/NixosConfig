{ config, pkgs, ... }:
{
  services.zerotierone = {
    enable = true;
    joinNetworks = [
    ];
  };
  services.xserver.enable = true;
  services.printing.drivers = [ pkgs.brlaser ];
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  services.flatpak.enable = true;
  services.rustdesk-server = {
    enable = true;
    openFirewall = true;
    signal.relayHosts = [ "example.com" ];
  };
  #Services

  #SSH For the same reason
  services.openssh.enable = true;

  #Printing
  services.printing.enable = true;

  #Pipewire by default
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;
  services.pcscd.enable = true;
  services.xrdp.enable = true;
  services.xrdp.defaultWindowManager = "start-cosmic";
  services.xrdp.openFirewall = true;
}
