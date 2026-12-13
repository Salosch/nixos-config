{ pkgs-unstable ,username, ... }:

{

  programs.steam = {
    enable = true;
    package = pkgs-unstable.steamWithMillennium;
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };


  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  boot.kernel.sysctl."net.ipv4.tcp_mtu_probing" = 1;

  users.users.${username}.extraGroups = [ "gamemode" ];
}
