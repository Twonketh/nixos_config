{ config, pkgs, caelestia-dots, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Bootloader: CHECK this against /etc/nixos/configuration.nix after install
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "kronus";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Stockholm";

  users.users.saga = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    hashedPassword = "$y$j9T$NgUZHuNiBU7Slki8J0XrK.$S73ulb2Pbvee.TW05.kzH5ytSv2LLh10W5hRyNf4gr0";
  };

  users.mutableUsers = false;

  programs.hyprland = { enable = true; withUWSM = true; };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  environment.systemPackages = with pkgs; [ git kitty ];
  home-manager = {
    backupFileExtension = "bak";

    useGlobalPkgs = true;
    useUserPackages = true;

    users.saga = { 
      programs.home-manager.enable = true; 
      programs.caelestia = {
        enable =true;
        cli.enable = true;
      };
      home.stateVersion = config.system.stateVersion;
      wayland.windowManager.hyprland = {
        enable = true;
        systemd.enable = false;
      };

      xdg.configFile = {
        "hypr/hyprland.lua".source = "${caelestia-dots}/hypr/hyprland.lua";
        "hypr/variables.lua".source = "${caelestia-dots}/hypr/variables.lua";
        "hypr/hyprland".source = "${caelestia-dots}/hypr/hyprland";
        "hypr/utils".source = "${caelestia-dots}/hypr/utils";
        "hypr/scheme/default.lua".source = "${caelestia-dots}/hypr/scheme/default.lua";
        };
      };
    };
  };

  system.stateVersion = "26.11";
}