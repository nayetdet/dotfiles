_: {
  services.flatpak.packages = [ "com.bitwarden.desktop" ];
  xdg.configFile."autostart/bitwarden.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Bitwarden
    Exec=flatpak run com.bitwarden.desktop
    X-GNOME-Autostart-enabled=false
    Hidden=true
  '';
}
