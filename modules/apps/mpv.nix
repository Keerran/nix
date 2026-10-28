{
  home.modules.pc = { pkgs, ... }: {
    programs.mpv = {
      enable = true;
      scripts = with pkgs.mpvScripts; [
        thumbnail
        videoclip
      ];
    };
  };
}
