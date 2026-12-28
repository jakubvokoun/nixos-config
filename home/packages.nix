# The full user package set, shared by every host.
{
  inputs,
  lib,
  config,
  pkgs,
  pkgsUnstable,
  ...
}:
let
  llm-agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  home.packages = with pkgs; [
    # Nix tools
    compose2nix
    nh
    nixfmt

    # Python
    (pkgs.python314.withPackages (ppkgs: [
      ppkgs.ipython
      ppkgs.pip-tools
    ]))

    # Go
    air
    delve
    go_1_26
    gocover-cobertura
    gopls
    gotestsum
    gotools
    templ

    # Rust
    gcc
    rustup

    # NodeJS
    bun
    nodejs

    # CLI - system & monitoring
    btop
    duf
    fastfetch
    htop
    smartmontools
    systemctl-tui
    viddy
    wiper

    # CLI - files & navigation
    bat
    fd
    mc
    ranger
    tree
    unzip
    yazi

    # CLI - search, text & data
    glow
    jq
    mdformat
    ripgrep
    slides
    yamlfix
    yamlfmt
    yq-go

    # CLI - git (container tools live in system/mixins/podman.nix)
    lazygit
    tig

    # CLI - databases
    litecli
    mariadb.client
    mycli
    pgcli
    sqlite

    # CLI - security & secrets
    age
    bubblewrap
    gnupg
    gopass
    openssl
    sops

    # CLI - shell tooling
    shellcheck
    shellspec
    shfmt
    tlrc

    # CLI - docs & misc
    mermaid-cli
    openvpn
    tinymist
    typst
    typstyle

    # Browsers
    firefox
    google-chrome
    librewolf

    # Communication
    karere
    telegram-desktop
    slack
    thunderbird

    # FTP
    filezilla

    # Remote desktop
    #remmina
    rustdesk

    # Work - cloud & infra
    ansible
    ansible-language-server
    ansible-lint
    awscli2
    aws-vault
    dig
    doggo
    packer
    ssm-session-manager-plugin
    tenv
    vagrant

    # Work - kubernetes
    k6
    k9s
    kind
    # minikube >= 1.39 also ships bin/kubectl (a symlink to itself).
    (lib.hiPrio kubectl)
    kubectx
    kubernetes-helm
    helm-ls
    kustomize
    minikube
    tilt

    # Work - build & CI
    bazel
    gitlab-ci-local
    gnumake
    just
    pkgsUnstable.gh
    pkgsUnstable.glab
    prettier

    # Work - dev containers
    devcontainer

    # Work - security & supply chain
    checkov
    cosign
    djlint
    gitleaks
    hadolint
    lazyjournal
    semgrep
    pkgsUnstable.grype
    pkgsUnstable.syft
    pkgsUnstable.trivy
    pkgsUnstable.zarf

    # Work GUI
    devtoolbox
    gitg
    seabird
    sourcegit

    # Office
    galculator
    gnuplot
    hunspell
    hunspellDicts.cs_CZ
    hunspellDicts.de_DE
    hunspellDicts.en_US
    libreoffice
    marp-cli
    # Electron 43 breaks the renderer `webFrame` IPC (UnhandledPromiseRejectionWarning
    # spam); drop the pin once nixpkgs obsidian runs clean on the default electron.
    #(obsidian.override { electron = electron_42; })
    obsidian

    # Multimedia
    audacity
    gimp
    inkscape
    spotify
    kooha

    # Misc
    cheese
    gnome-pomodoro
    keepassxc
    meld
    newsflash
    overskride
    seahorse

    # 3D print
    openscad
    super-slicer

    # AI
    pkgsUnstable.kiro
    pkgsUnstable.kiro-cli
    llm-agents.claude-code
    llm-agents.codegraph
    llm-agents.opencode
    llm-agents.openspec
    llm-agents.pi
    llm-agents.omp
  ];
}
