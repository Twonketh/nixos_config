{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Bootloader: CHECK this against /etc/nixos/configuration.nix after install
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "kronus";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Stockholm";

  # FILL IN: use the same username you pick in the installer
  users.users.YOURNAME = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  environment.systemPackages = with pkgs; [ git ];

  # FILL IN: copy the number from /etc/nixos/configuration.nix after install.
  # Never change it afterwards.
  system.stateVersion = "XX.XX";
}