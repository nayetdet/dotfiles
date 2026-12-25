_: {
  services.flatpak.packages = [ "com.spotify.Client" ];
  services.flatpak.overrides."com.spotify.Client".Context.sockets = [
    "!wayland"
    "x11"
  ];

  xdg.configFile."spotify-flags.conf".text = ''
    --ozone-platform=x11
    --disable-features=UseOzonePlatform
  '';
}
