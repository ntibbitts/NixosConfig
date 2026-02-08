<<<<<<< HEAD
{config, pkgs, ...}:

#System Packages 
  {
    environment.systemPackages = with pkgs; [
    	gnupg
	hyprpaper
	kitty
	libreoffice
	lynx
	muse-sounds-manager
	musescore
	neovim
	pinentry
	prismlauncher
	quickemu
	tmux
	tuxguitar
	waybar
	wget
	winetricks
	wineWowPackages.staging
	wofi
	zoom
];
    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    services.xserver.enable = true;
    services.printing.drivers = [ pkgs.brlaser];
    services.xserver.displayManager.gdm.enable = true;
services.xserver.desktopManager.gnome.enable = true;
    programs.hyprland={
	enable = true;
	withUWSM = true;
	xwayland.enable = true;
    };
    programs.steam = {
  enable = true;
  remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
  dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
};
    programs.fish.enable = true;
 virtualisation.libvirtd.enable = true;
services.flatpak.enable = true;
  
fonts.packages = with pkgs; [
  noto-fonts
  noto-fonts-cjk-sans
  noto-fonts-emoji
  liberation_ttf
  fira-code
  fira-code-symbols
  mplus-outline-fonts.githubRelease
  dina-font
  proggyfonts
    nerd-fonts.fira-code
  nerd-fonts.droid-sans-mono
  helvetica
];
  # if you use libvirtd on a desktop environment
  programs.virt-manager.enable = true; # can be used to manage non-local hosts as well
   
    services.rustdesk-server = {
  	enable = true;
	openFirewall = true;
	signal.relayHosts = ["example.com"];
    };


    programs.bash = {
	interactiveShellInit = ''
    if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
    then
      shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
      exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
    fi
  '';
    	};
	programs.firefox.enable = true;
	programs.git.enable = true;
	nixpkgs.config.allowUnfree = true;
	
#Services
	
	#tailscale enabled for personal remote access
	services.tailscale.enable=true;
	
	#SSH For the same reason 
	services.openssh.enable = true;


	#Printing
	services.printing.enable = true;

	#Pipewire by default
	services.pulseaudio.enable = false;
	security.rtkit.enable=true;
	services.pipewire = {
		enable=true;
		alsa.enable=true;
		alsa.support32Bit=true;
		pulse.enable = true;
		jack.enable=true;
		};

	hardware.bluetooth.enable = true;
	hardware.bluetooth.powerOnBoot = true;
	services.blueman.enable = true;
services.pcscd.enable = true;
programs.gnupg.agent = {
   enable = true;
   enableSSHSupport = true;
};

    }
=======
{ config, pkgs, ... }:

#System Packages
{
  environment.systemPackages = with pkgs; [
    discord
    freetube
    gnupg
    hyprpaper
    kitty
    libreoffice
    lynx
    muse-sounds-manager
    musescore
    neovim
    pinentry
    prismlauncher
    quickemu
    tmux
    tuxguitar
    vscode
    waybar
    wget
    winetricks
    wineWowPackages.staging
    wofi
    zoom
    #unstable.tailscale
    (python3.withPackages (
      ps: with ps; [
        pandas
        requests
      ]
    ))
    pkgs.nixfmt-rfc-style
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  #services.tailscale.enable = true;
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
  };
  programs.fish.enable = true;
  virtualisation.libvirtd.enable = true;

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-emoji
    liberation_ttf
    fira-code
    fira-code-symbols
    mplus-outline-fonts.githubRelease
    dina-font
    proggyfonts
    nerd-fonts.fira-code
    nerd-fonts.droid-sans-mono
    #  helvetica
  ];
  # if you use libvirtd on a desktop environment
  programs.virt-manager.enable = true; # can be used to manage non-local hosts as well

  programs.bash = {
    interactiveShellInit = ''
      if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
      then
        shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
        exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
      fi
    '';
  };
  programs.firefox.enable = true;
  programs.git.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

}
>>>>>>> 375dbeb (Add files stripped of sensitive data.)
