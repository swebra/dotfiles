{pkgs-unstable, ...}: {
  # Waiting on https://nixpkgs-tracker.ocfox.me/?pr=602224
  home.packages = [pkgs-unstable.discord];
}
