{
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.codex-desktop-linux.homeManagerModules.default ];

  programs.codexDesktopLinux.enable = true;

  home.packages = with pkgs; [
    codex
    github-copilot-cli
  ];
}
