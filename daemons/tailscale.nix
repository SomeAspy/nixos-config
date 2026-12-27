{
  services.tailscale = {
    useRoutingFeatures = "client";
    enable = true;
    extraSetFlags = [
      "--operator=aiden"
      "--accept-dns=true"
      "--accept-routes=true"
      "--shields-up=true"
    ];
  };
}
