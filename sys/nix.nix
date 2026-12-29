{
  inputs,
  pkgs,
  ...
}: {
  environment.systemPackages = [inputs.nix-bin.packages.${pkgs.stdenv.hostPlatform.system}.client];

  system.stateVersion = "25.05";

  documentation.enable = false;
  documentation.man.cache.enable = false;

  nix = {
    package = pkgs.nixVersions.stable;

    daemonCPUSchedPolicy = "idle";
    daemonIOSchedPriority = 7;

    settings = {
      experimental-features = ["nix-command" "flakes"];
      trusted-users = ["root" "@wheel"];

      # NOTE: fail curl after 5 seconds, rebuild from source if fetching cache fails
      connect-timeout = 20;
      stalled-download-timeout = 20;
      fallback = true;

      extra-substituters = ["https://cache.rusty-cluster.net"];
      extra-trusted-public-keys = ["cache.rusty-cluster.net-1:SjshNzbd/UPs9xqlh+rzpWEPicyA7FgyCB/a6ORlGHA="];
    };
  };
}
