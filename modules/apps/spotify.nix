{ inputs, ... }:
{
  home.modules.pc =
    { pkgs, ... }:
    {
      imports = [
        inputs.spicetify-nix.homeManagerModules.default
      ];

      programs.spicetify =
        let
          spicetify = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
        in
        {
          enable = true;
          theme = spicetify.themes.catppuccin;
          colorScheme = "mocha";
          enabledExtensions = with spicetify.extensions; [
            shuffle
            fullAlbumDate
            goToSong
            skipStats
            showQueueDuration
            lastfm
            hidePodcasts
            sectionMarker
            skipAfterTimestamp
            catJamSynced
            spicyLyrics
          ];
        };
    };
}
