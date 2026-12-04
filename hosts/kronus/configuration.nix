{ config, pkgs, caelestia-dots, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  nixpkgs.config.allowUnfree = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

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

  preservation = {
    enable = true;
    preserveAt."/persistent" = {
      directories = [ 
        "/etc/secureboot"
        "/var/lib/fprint"
        "/var/lib/fwupd"
        "/var/lib/libvirt"
        "/var/lib/power-profiles-daemon"
        "/var/lib/systemd/coredump"
        "/var/lib/systemd/rfkill"
        "/var/lib/systemd/timers"
        "/var/log"
        {
          directory = "/var/lib/nixos";
          inInitrd = true;
        }
      ];
      files = [
        {
          file = "/etc/machine-id";
          inInitrd = true;
        }
        {
          file = "/etc/ssh/ssh_host_ed25519_key";
          how = "symlink";
          configureParent = true;
          inInitrd = true;
          mode = "0600";
        }
        {
          file = "/etc/ssh/ssh_host_ed25519_key.pub";
          how = "symlink";
          configureParent = true;
          inInitrd = true;
        }
        {
          file = "/var/lib/systemd/random-seed";
          how = "symlink";
          inInitrd = true;
          configureParent = true;
          mode = "0600";
        }
      ];
    };
  };

  system.stateVersion = "26.11";
}
