{
  services.punktfunk.host = {
    enable = true;
    users = [ "robert" ];     # joins the input and punktfunk groups
    openFirewall = true;
    desktopSession = true;   # on a machine somebody logs into
    settings = { RUST_LOG = "info"; };   # written to host.env
  };
}
