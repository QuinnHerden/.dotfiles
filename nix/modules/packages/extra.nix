{
  common =
    pkgs: with pkgs; [
      duckdb
      gnupg
      lazydocker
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
      fastfetch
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
      pay-respects
      tmux
      tree
      tree-sitter
      vim
      zoxide
    ];

  linux =
    pkgs: with pkgs; [
      feh
      # Linux only: fails to build on darwin since 26.11 (uses Linux netfilter).
      netclient
    ];

  linuxX86 =
    pkgs: with pkgs; [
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
      "tranvuongquocdat/sidescreen/sidescreen"
      "zotero"
    ];
    masApps = {
      "Keynote" = 409183694;
      "Readest - eBook Reader" = 6738622779;
    };
  };
}
