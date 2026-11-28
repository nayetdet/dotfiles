_: {
  services.flatpak.packages = [ "org.vinegarhq.Sober" ];
  services.flatpak.overrides = {
    "org.vinegarhq.Sober" = {
      Context = {
        devices = [
          "input"
        ];
        sockets = [
          "!wayland"
          "pulseaudio"
          "x11"
        ];
      };
    };
  };
}
