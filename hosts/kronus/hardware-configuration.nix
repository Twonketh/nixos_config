{
    boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "usbhid" "nvme" "usb_storage" "sd_mod" ];
    boot.initrd.kernelModules = [];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" = {
      device = "none";
      fsType = "tmpfs";
      options = [ "size=2G" "mode=755" ];
    };

    fileSystems."/persistent" = {
      device = "/dev/disk/by-uuid/e0f495b6-8445-40c8-a4f3-40ec06de7c10";
      fsType = "btrfs";
      options = [ "noatime" "compress=zstd" "subvol=persistent" ];
      neededForBoot = true;
    };

    fileSystems."/nix" = {
      device = "/dev/disk/by-uuid/e0f495b6-8445-40c8-a4f3-40ec06de7c10";
      fsType = "btrfs";
      options = [ "noatime" "compress=zstd" "subvol=nix" ];
    };

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/09CB-FE2A";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

    swapDevices = [];

    nixpkgs.hostPlatform = "x86_64-linux";
    hardware.cpu.amd.updateMicrocode = true;
}