# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "Faptop"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Oslo";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "nb_NO.UTF-8";
    LC_IDENTIFICATION = "nb_NO.UTF-8";
    LC_MEASUREMENT = "nb_NO.UTF-8";
    LC_MONETARY = "nb_NO.UTF-8";
    LC_NAME = "nb_NO.UTF-8";
    LC_NUMERIC = "nb_NO.UTF-8";
    LC_PAPER = "nb_NO.UTF-8";
    LC_TELEPHONE = "nb_NO.UTF-8";
    LC_TIME = "nb_NO.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the Cinnamon Desktop Environment.
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.cinnamon.enable = true;
  
  # Turns on Numlock on boot
  services.xserver.displayManager.lightdm.extraSeatDefaults = ''
    greeter-setup-script=/run/current-system/sw/bin/numlockx on
  '';
  
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "no";
    variant = "nodeadkeys";
  };

  # programs.hyprland = {
  #   enable = true;
  #   withUWSM = true; # recommended for most users
  #   xwayland.enable = true; # Xwayland can be disabled.
  # };

  # Configure console keymap
  console.keyMap = "no";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };


  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.faptop = {
    isNormalUser = true;
    description = "Faptop";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = false;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  
virtualisation.docker.rootless = {
  enable = true;
  setSocketVariable = true;
};

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = [
    #User apps    
    pkgs.steam
    pkgs.steamcmd
    pkgs.vesktop
    pkgs.copyq
    pkgs.vivaldi
    pkgs.firefox
    pkgs.bitwarden-desktop
    pkgs.dropbox
    pkgs.tor-browser

    #System apps
    pkgs.gnome-system-monitor
    pkgs.vulkan-loader
    pkgs.vulkan-tools
    pkgs.numlockx

    #Dev apps
    #pkgs.elasticsearch
    #pkgs.postgresql
    pkgs.git
    pkgs.nodejs_24
    #pkgs.temurin-bin
    #pkgs.javaPackages.compiler.temurin-bin.jdk-25
    pkgs.maven
    pkgs.vim
    pkgs.wget
    pkgs.curl
    pkgs.sublime
    pkgs.jetbrains-toolbox
    pkgs.docker
    pkgs.docker-compose
  ];


  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.xone.enable = true;
  hardware.steam-hardware.enable = true;
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = false; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = false; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = false; # Open ports in the firewall for Steam Local Network Game Transfers
  };

  # --- Automatic system upgrades ---
  system.autoUpgrade = {
    enable = true;
    allowReboot = false;      # set to true if you want unattended reboots
    channel = "https://channels.nixos.org/nixos-unstable"; 
    # or: "https://channels.nixos.org/nixos-24.05" (stable)
  };

  # --- Automatic garbage collection ---
  nix.gc = {
    automatic = true;
    dates = "daily";          # when to run GC
    options = "--delete-generations +5";  # keep last 5 generations
  };
  
  nix.settings.auto-optimise-store = false;


  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?

}
