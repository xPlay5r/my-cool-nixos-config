{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    tcpdump
    wireshark-cli
    iproute2
  ];
}
