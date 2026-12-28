{
  pkgs,
  ...
}:
{
  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  services.kmscon = {
    enable = true;
    config = {
      font-engine = "pango";
      font-size = 14;
      font-name = "JetBrainsMono Nerd Font";
    };
  };
}
