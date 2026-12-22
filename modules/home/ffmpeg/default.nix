{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    ffmpeg
    calf
  ];
}
# vim:ts=2:
