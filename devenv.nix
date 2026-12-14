{
  pkgs,
  ...
}:

{
  packages = [
    pkgs.bashInteractive
    pkgs.cargo-audit
    pkgs.cargo-deny
    pkgs.go-task
    pkgs.dprint
    pkgs.dprint-plugins.dprint-plugin-toml
    # The `badness` CLI is deliberately not declared here: it is not in devenv's
    # pinned nixpkgs. Run the parity check against the CLI release pinned in CI
    # or a local build of that release.
  ];

  languages = {
    rust = {
      enable = true;
      toolchainFile = ./rust-toolchain.toml;
    };
  };

  git-hooks = {
    hooks = {
      clippy = {
        enable = false;
        settings = {
          allFeatures = true;
        };
      };

      rustfmt = {
        enable = true;
      };
    };
  };
}
