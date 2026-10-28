{
  nixos.modules.grub = {pkgs, ...}: {
    environment.systemPackages = [
      pkgs.grub2
    ];

    boot.loader.grub = {
      enable = true;
      useOSProber = true;
      devices = [ "nodev" ];
      efiSupport = true;
    };
    boot.loader.efi.canTouchEfiVariables = true;
  };
}
