{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  programs.ghostty = {
    enable = true;
    settings = {
      font-size = 12;
      font-family = "JetBrainsMono Nerd Font";
      font-feature = [
        "-dlig"
        "-liga"
        "-calt"
      ];
      freetype-load-flags = [
        "hinting"
        "no-force-autohint"
        "autohint"
        "no-light"
      ];
      bold-is-bright = true;
      copy-on-select = "clipboard";
      # Not "native": on Ghostty 1.4 (Linux) it washes out every colour,
      # as if sRGB were encoded twice (#1e1e2e shows as ~#5e5e76).
      alpha-blending = "linear-corrected";
      theme = "iTerm2 Tango Dark";
      window-theme = "light";
      window-decoration = "server";
      window-padding-x = [
        0
        0
      ];
      window-padding-y = [
        0
        0
      ];
      term = "xterm-256color";
    };
  };
}
