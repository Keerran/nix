{
  home.modules.pc = { pkgs, ... }: {
    home.packages = with pkgs; [
      vesktop
    ];
  };
}
