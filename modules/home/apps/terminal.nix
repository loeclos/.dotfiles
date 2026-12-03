{
  config,
  theme,
  repoRoot,
  apps,
  ...
}:
{

  programs.ghostty = {
    enable = apps.terminalName == "ghostty";

    installVimSyntax = true;

    enableZshIntegration = true;

    settings = {
      background = theme.palette.bg;
      foreground = theme.palette.fg;
      cursor-color = theme.palette.accent;
      selection-background = theme.palette.surface;
      selection-foreground = theme.palette.fg;
      palette = [
        "0=${theme.palette.bgAlt}"
        "1=${theme.palette.red}"
        "2=${theme.palette.green}"
        "3=${theme.palette.yellow}"
        "4=${theme.palette.blue}"
        "5=${theme.palette.purple}"
        "6=${theme.palette.aqua}"
        "7=${theme.palette.fgAlt}"
        "8=${theme.palette.gray}"
        "9=${theme.palette.brightRed}"
        "10=${theme.palette.brightGreen}"
        "11=${theme.palette.brightYellow}"
        "12=${theme.palette.brightBlue}"
        "13=${theme.palette.brightPurple}"
        "14=${theme.palette.brightAqua}"
        "15=${theme.palette.bg0}"
      ];
      font-family = "${theme.fonts.mono} ${toString theme.fonts.size}";
      font-size = theme.fonts.size;

      background-opacity = 1;

      window-padding-x = 3;
      window-padding-y = 3;

      custom-shader-animation = "always";

      confirm-close-surface = false;
    };
  };

}
