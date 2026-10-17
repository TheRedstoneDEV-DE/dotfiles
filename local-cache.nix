{ ... }:
{
  # :: mesh caching :: #
  services.harmonia.cache.enable = true;
  nix.settings = {
    substituters = [
      "http://archives.citadel.space:8080/"
      "https://cache.nixos.org/"
    ];
    trusted-substituters = [
      "http://archives.citadel.space:8080"
      "http://[201:a5c6:bb84:7d1f:1f8e:538c:c643:ba2b]:5000?priority=30"
      "http://[201:4e02:e20f:f453:1257:64e4:6074:aca6]:5000?priority=30"
      "https://cache.nixos.org/"
    ];
  };
  networking.firewall.interfaces."tun0".allowedTCPPorts = [ 5000 ];
}
