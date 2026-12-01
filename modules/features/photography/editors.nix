{
  flake.modules.nixos.photography = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ darktable ];
  };

  flake.modules.darwin.photography = { pkgs, ... }: {
    environment.systemPackages = [
      # Our brew-api feed defaults to Intel; brew-nix assumes it defaults to ARM.
      (if pkgs.stdenv.hostPlatform.isAarch64 then
        pkgs.brewCasks.darktable.override { variation = "arm64_tahoe"; }
      else
        pkgs.brewCasks.darktable)
    ];
  };
}
