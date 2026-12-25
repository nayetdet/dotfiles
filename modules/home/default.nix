{
  self,
  host,
  pkgs,
  ...
}:
{
  imports = [
    (self + /modules/home/flatpak/bitwarden.nix)
    (self + /modules/home/flatpak/discord.nix)
    (self + /modules/home/flatpak/firefox.nix)
    (self + /modules/home/flatpak/flameshot.nix)
    (self + /modules/home/flatpak/sober.nix)
    (self + /modules/home/flatpak/spotify.nix)
    (self + /modules/home/flatpak/steam.nix)
    (self + /modules/home/system/bash.nix)
    (self + /modules/home/system/btop.nix)
    (self + /modules/home/system/direnv.nix)
    (self + /modules/home/system/flatpak.nix)
    (self + /modules/home/system/ghostty.nix)
    (self + /modules/home/system/gnome.nix)
    (self + /modules/home/system/llm-agents.nix)
    (self + /modules/home/system/nautilus.nix)
    (self + /modules/home/system/nvim.nix)
    (self + /modules/home/system/papirus.nix)
    (self + /modules/home/system/scrcpy.nix)
    (self + /modules/home/system/vim.nix)
    (self + /modules/home/system/vscodium.nix)
    (self + /modules/home/system/yazi.nix)
    (self + /modules/home/system/zellij.nix)
    (self + /modules/home/system/zsh.nix)
  ];

  # Nix
  nixpkgs.config.allowUnfree = true;

  # Home
  home.stateVersion = host.stateVersion;
  home.username = host.user.username;
  home.homeDirectory = "/home/${host.user.username}";

  # System Packages
  home.packages = with pkgs; [
    # Development Tools
    devcontainer
    git
    git-lfs
    gh
    gnumake
    ansible
    awscli2
    terraform
    ngrok
    distrobox
    k3d
    kind
    kubectl
    kubernetes-helm

    # Terminal Tools
    fastfetch
    fzf
    zoxide
    tmux
    tree
    ffmpeg
    yt-dlp

    # GNOME Core Apps
    gnome-clocks
    gnome-disk-utility
    gnome-system-monitor
    gnome-tweaks

    # Utilities
    arp-scan
    dnsutils
    ethtool
    file
    iperf3
    iproute2
    jq
    lsof
    mtr
    net-tools
    nmap
    subfinder
    p7zip
    pciutils
    procps
    psmisc
    ripgrep
    socat
    tcpdump
    traceroute
    unzip
    usbutils
    util-linux
    whois
    zip
  ];

  # Flatpak Packages
  services.flatpak.packages = [
    # Browsers
    "com.brave.Browser"

    # Communication
    "us.zoom.Zoom"

    # Development
    "com.ranfdev.DistroShelf"
    "com.usebruno.Bruno"
    "com.mongodb.Compass"
    "com.redis.RedisInsight"
    "io.dbeaver.DBeaverCommunity"

    # GNOME Core Apps
    "org.gnome.baobab"
    "org.gnome.Calculator"
    "org.gnome.Decibels"
    "org.gnome.Evince"
    "org.gnome.Loupe"
    "org.gnome.Music"
    "org.gnome.Snapshot"
    "org.gnome.SimpleScan"
    "org.gnome.TextEditor"
    "org.gnome.Totem"

    # Documents
    "org.libreoffice.LibreOffice"
    "md.obsidian.Obsidian"

    # Downloading
    "org.qbittorrent.qBittorrent"

    # Entertainment
    "com.stremio.Stremio"

    # Screen Recording
    "com.obsproject.Studio"

    # Gaming
    "org.prismlauncher.PrismLauncher"
    "sh.ppy.osu"

    # Remote Access
    "com.anydesk.Anydesk"
    "com.parsecgaming.parsec"

    # Security
    "com.bitwarden.desktop"

    # Permissions & Tweaks
    "ca.desrt.dconf-editor"
    "com.github.tchx84.Flatseal"

    # Utilities
    "com.vysp3r.ProtonPlus"
    "com.belmoussaoui.Decoder"
    "net.codelogistics.clicker"
  ];
}
