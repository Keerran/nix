{
  home.modules.shell = { pkgs, ... }: {
    programs = {
      zoxide.enable = true;
      bat.enable = true;
    };

    home.packages = with pkgs; [ p7zip ffmpeg ];
  };
}
