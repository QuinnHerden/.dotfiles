{
  common =
    pkgs: with pkgs; [
      bat
      curlie
      dnsutils
      eslint_d
      eza
      fastfetch
      fzf
      git
      gnugrep
      htop
      lazygit
      neovim
      openssl
      pay-respects
      pipx
      postgresql
      posting
      pre-commit
      prettierd
      ripgrep
      tmux
      tree
      tree-sitter
      vim
      zoxide
    ];

  # Heavy tools not needed in lightweight/container environments
  heavy =
    pkgs: with pkgs; [
      ffmpeg
      httrack
      ollama
      openvpn
      pandoc
      potrace
    ];

  # claude-code is here (not common) so every Linux host and dev container gets
  # the nixpkgs build, while the Mac keeps its Homebrew cask.
  linux =
    pkgs: with pkgs; [
      claude-code
      xclip
    ];

  linuxX86 =
    pkgs: with pkgs; [
    ];

  linuxGui =
    pkgs: with pkgs; [
      alacritty
      bitwarden-cli
      bitwarden-desktop
      brave
      brightnessctl
      feh
      obsidian
      qutebrowser
      rofi
    ];

  darwin = {
    brews = [ ];
    casks = [
      "amethyst"
      "brave-browser"
      "flux-app"
      "hiddenbar"
      "iterm2"
      "karabiner-elements"
      "libreoffice"
      "malwarebytes"
      "obsidian"
      "protonvpn"
      "rocket"
      "scroll-reverser"
      "sound-control"
      "vlc"
      "yubico-yubikey-manager"
    ];
    masApps = { };
  };
}
