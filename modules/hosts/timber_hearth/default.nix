{ config, ... }: {
  nixos.configurations.timber_hearth.module = {
    system.stateVersion = "24.11";

    imports = with config.nixos.modules; [
      ./_hardware.nix
      base
      catppuccin
      nvidia
      pc
      grub
    ];

    home-manager.useGlobalPkgs = true;
    home-manager.users."keerran" = {
      imports = with config.home.modules; [
        base
        catppuccin
        dev
        pc
        shell
        hyprland
      ];
    };

    fileSystems."/mnt/shared" = {
      device = "dev/disk/by-uuid/086AD1657A2F1B65";
      fsType = "ntfs";
      options = [
        "uid=1000"
        "gid=1000"
        "allow_other"
      ];
    };

    services.getty.autologinUser = "keerran";

    users.users.keerran = {
      isNormalUser = true;
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };
}
