{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  programs.vscode = {
    enable = true;
    profiles.default = {
      userSettings = {
        "editor.fontFamily" = "JetBrainsMono Nerd Font";
        "editor.fontLigatures" = false;
        "editor.fontSize" = 14;
        "editor.formatOnSave" = false;
        "editor.lineNumbers" = "on";
        "editor.minimap.enabled" = false;
        "editor.renderWhitespace" = "all";

        "telemetry.telemetryLevel" = "off";

        # Extensions come from Nix; a self-update rewrites extensions.json and hides them.
        "extensions.autoUpdate" = false;
        "extensions.autoCheckUpdates" = false;

        "terminal.integrated.fontFamily" = "JetBrainsMono Nerd Font";
        "terminal.integrated.fontSize" = 14;

        "files.associations" = {
          "**/roles/**/tasks/*.yml" = "ansible";
          "**/roles/**/vars/*.yml" = "ansible";
          "**/roles/**/defaults/*.yml" = "ansible";
          "**/playbooks/**/*.yml" = "ansible";
          "site.yml" = "ansible";
          "**/site.yml" = "ansible";
        };

        # nixpkgs ms-python.python ships without its bundled Jedi server, and
        # the Jedi fallback crashes. basedpyright provides the language server.
        "python.languageServer" = "None";

        "[helm-template]" = {
          "yaml.validate" = false;
          "yaml.format.enable" = false;
        };

        "workbench.colorTheme" = "Dark Modern";

        # The dark theme draws light text, unreadable on diagrams with light classDef fills.
        "markdown-mermaid.darkModeTheme" = "neutral";

        "claudeCode.preferredLocation" = "panel";
        # The extension runs `<wrapper> <bundled-claude> workspace-trust --json`.
        # Drop the bundled path, or the trust check fails and project settings stay unloaded.
        "claudeCode.claudeProcessWrapper" = "${pkgs.writeShellScript "claude-vscode-wrapper" ''
          case "$1" in
            */anthropic.claude-code-*/claude) shift ;;
          esac
          exec ${config.home.profileDirectory}/bin/claude "$@"
        ''}";

        # The extension imports `ansible` from this interpreter; the profile's
        # python3 env does not carry it.
        "ansible.python.interpreterPath" = "${
          pkgs.python3.withPackages (ps: [ ps.ansible-core ])
        }/bin/python3";
      };
      extensions =
        with pkgs.vscode-extensions;
        [
          # Extensions
          golang.go
          ms-python.python
          # Python language server; see python.languageServer.
          detachhead.basedpyright
          ms-python.pylint
          ms-python.black-formatter
          ms-vscode.makefile-tools
          ms-vscode-remote.remote-containers
          ms-azuretools.vscode-docker
          ms-kubernetes-tools.vscode-kubernetes-tools
          ms-toolsai.jupyter
          redhat.vscode-yaml
          redhat.ansible
          esbenp.prettier-vscode
          jnoortheen.nix-ide
          bmewburn.vscode-intelephense-client
          tim-koehler.helm-intellisense
          hashicorp.terraform
          hashicorp.hcl
          coolbear.systemd-unit-file
          eamodio.gitlens
          foxundermoon.shell-format
          rust-lang.rust-analyzer
          editorconfig.editorconfig
          mikestead.dotenv
          matthewpi.caddyfile-support
          nefrob.vscode-just-syntax
          fill-labs.dependi
          myriad-dreamin.tinymist
          arrterian.nix-env-selector
          tamasfe.even-better-toml
        ]
        ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
          {
            name = "latte";
            publisher = "kasik96";
            version = "0.18.2";
            sha256 = "sha256-olgoG2VMqk7IupwVm02AauqqGy6jzZdbu5YZfH11zo0=";
          }
          {
            name = "vscode-laravel";
            publisher = "laravel";
            version = "2.0.1";
            sha256 = "sha256-oiknaPXmScZBhheVmnWmE+P2gmJvugd8YrHEr53K9Vg=";
          }
          {
            name = "vscode-blade-formatter";
            publisher = "shufo";
            version = "0.26.4";
            sha256 = "sha256-MiWvrPSBXQIMgVQi4FFdmnkmCz8+/f7XkFz1+suPO8I=";
          }
          {
            name = "templ";
            publisher = "a-h";
            version = "0.0.35";
            sha256 = "sha256-WIBJorljcnoPUrQCo1eyFb6vQ5lcxV0i+QJlJdzZYE0=";
          }
          {
            name = "claude-code";
            publisher = "anthropic";
            version = "2.1.349";
            arch = "linux-x64";
            sha256 = "sha256-g6FurQBByeaCBg7RCQR6FvcQ1dHa1wSgh4rKcG2zSNo=";
          }
          {
            name = "mermaid-markdown-syntax-highlighting";
            publisher = "bpruitt-goddard";
            version = "1.8.1";
            sha256 = "sha256-Vq0I4LaRajocbCDTdXKSTLCt647hBLYBTFF+RmWytCA=";
          }
        ];
    };
  };
}
