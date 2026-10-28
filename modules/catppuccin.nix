{ inputs, ... }:
{
  nixos.modules.catppuccin = {
    imports = [
      inputs.catppuccin.nixosModules.default
    ];

    catppuccin = {
      enable = true;
      autoEnable = true;
      flavor = "mocha";
      accent = "maroon";
    };
  };

  home.modules.catppuccin = { pkgs, ... }: {
    imports = [
      inputs.catppuccin.homeModules.catppuccin
    ];

    catppuccin = {
      enable = true;
      autoEnable = true;
      flavor = "mocha";
      accent = "maroon";
    };

    gtk = {
      enable = true;
      theme = {
        name = "catppuccin-mocha-maroon-standard";
        package = pkgs.catppuccin-gtk.override {
          accents = [ "maroon" ];
          variant = "mocha";
        };
      };
    };
  };
}
