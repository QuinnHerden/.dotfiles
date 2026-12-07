{
  common =
    pkgs: with pkgs; [
      duckdb
      gnupg
      lazydocker
      netclient
      ngrok
      podman
      go
      jq
      nodejs
      pipx
      python314
      stylua
      uv
      wget
      whisper-cpp
      yarn
      bat
      curlie
      eslint_d
      eza
      ffmpeg
      fzf
      gawk
      gh
      git
      gnugrep
      htop
      httrack
      lazygit
      neofetch
      neovim
      ollama
      openssl
      openvpn
      pandoc
      postgresql
      posting
      potrace
      pre-commit
      prettierd
      ripgrep
      thefuck
      tmux
      tree
      tree-sitter
      vim
      zoxide
    ];

  linux =
    pkgs: with pkgs; [
      feh
    ];

  linuxX86 =
    pkgs: with pkgs; [
    ];

  # macOS-only nix packages. freetube: its Homebrew cask was disabled 2026-09-01 (fails
  # Gatekeeper); nixpkgs builds it for aarch64-darwin. nix-darwin puts GUI apps in
  # /Applications/Nix Apps, and they update with the flake's nixpkgs pin.
  darwinNix =
    pkgs: with pkgs; [
      freetube
    ];

  darwin = {
    brews = [
      "autotrace"
    ];
    casks = [
      "4k-stogram"
      "affinity-designer"
      "affinity-photo"
      "affinity-publisher"
      "anki"
      "bitwarden"
      "claude-code"
      "google-drive"
      "nextcloud"
      "qgis"
      "zotero"
    ];
    masApps = {
      "Keynote" = 409183694;
      "Readest - eBook Reader" = 6738622779;
    };
  };
}
