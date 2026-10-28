{
  home.modules.pc = {pkgs, ...}: {
    home.packages = [
      pkgs.floorp-bin
    ];
  };
}
