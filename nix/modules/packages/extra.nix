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
      flac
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

  darwin = {
    brews = [
      "autotrace"
      "chromaprint"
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
      "tranvuongquocdat/sidescreen/sidescreen"
      "zotero"
    ];
    masApps = {
      "Keynote" = 409183694;
      "Readest - eBook Reader" = 6738622779;
    };
  };
}
