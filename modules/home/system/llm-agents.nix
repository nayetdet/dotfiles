{ inputs, pkgs, ... }:
let
  computerUseLinuxPackage = pkgs.rustPlatform.buildRustPackage {
    pname = "computer-use-linux";
    version =
      (builtins.fromTOML (builtins.readFile "${inputs.computer-use-linux}/Cargo.toml")).package.version;
    src = inputs.computer-use-linux;
    cargoLock.lockFile = "${inputs.computer-use-linux}/Cargo.lock";
    cargoBuildFlags = [ "--bins" ];
    doCheck = false;
    env = {
      CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
      CARGO_PROFILE_RELEASE_LTO = "false";
    };
  };
in
{
  programs.github-copilot-cli.enable = true;
  programs.codex = {
    enable = true;
    package = pkgs.codex;
    mutableSettings = true;
    plugins = [ "${inputs.computer-use-linux}/plugins/computer-use-linux" ];
  };

  home.file.".local/share/gnome-shell/extensions/computer-use-linux@avifenesh.dev".source =
    "${inputs.computer-use-linux}/gnome-shell-extension/computer-use-linux@avifenesh.dev";

  home.packages = [ computerUseLinuxPackage ];
  home.sessionVariables = {
    COMPUTER_USE_LINUX_BIN = "${computerUseLinuxPackage}/bin/computer-use-linux";
    COMPUTER_USE_LINUX_COSMIC_HELPER = "${computerUseLinuxPackage}/bin/computer-use-linux-cosmic";
    COMPUTER_USE_LINUX_INDICATOR_BIN = "${computerUseLinuxPackage}/bin/computer-use-linux-indicator";
  };

  dconf.settings."org/gnome/shell".enabled-extensions = [ "computer-use-linux@avifenesh.dev" ];
}
