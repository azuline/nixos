{
  cliBundle =
    { pkgs, ... }:
    {
      imports = [
        ./aerc
        ./bash
        ./fish
        ./git
        ./gpg
        ./neovim
        ./nnn
        ./readline
        ./ssh
        ./syncthing
        ./tmux
      ];

      home.packages =
        with pkgs;
        [
          flexget
          autossh
          bat
          bc
          cmake
          coreutils
          curl
          dasel
          decrypt-frieren
          decrypt-pdf
          dnsutils
          edit-toc
          exiftool
          fd
          ffmpeg
          file
          file-uploader
          findutils
          fx
          fzf
          gawk
          (lib.setPrio 15 gcc) # it conflicts with clang
          ghostscript
          gnumake
          gnused
          graphviz
          hexyl
          htop
          imagemagick
          jq
          llm
          mkcert
          mktorrent
          moreutils
          fastfetch
          nix-search-cli
          nmap
          ocrmypdf
          openssl
          optipng
          p7zip
          (lib.hiPrio parallel-full) # parallel is also part of moreutils
          pass
          pdfgrep
          pdftk
          pngquant
          poetry
          poppler-utils
          procps
          pstree
          python
          qpdf
          rclone
          rename
          ripgrep
          rsync
          socat
          sox
          speedtest-cli
          sqlite-interactive
          sshfs
          tailnet-switch
          tcpdump
          tectonic
          termdown
          tesseract
          trash-cli
          tree
          unixtools.netstat
          unrar
          unzip
          w3m
          wget
          whois
          wireguard-tools
          woff2
          xclip
          pinentry-curses
          xan
          yq-go
          zip
        ]
        ++ lib.optionals stdenv.hostPlatform.isLinux [
          bubblewrap
          inotify-tools
          wl-clipboard
        ];
    };

  devBundle =
    { pkgs, ... }:
    {
      imports = [
        ./direnv
        # ./figma-agent  # Broken.
        ./gh
        ./ghc
      ];

      home.packages = with pkgs; [
        act
        bfg-repo-cleaner
        biome
        black
        buf
        cabal-install
        ccls
        clang
        clang-tools
        devenv
        docker
        docker-compose
        dotnet-sdk_10
        dune_3
        # gdb  # TODO(revive)
        delta
        go
        gofumpt
        golangci-lint
        gopls
        haskell-language-server
        haskellPackages.implicit-hie
        jdk11
        jujutsu
        just
        kind
        kube-linter
        kubectl
        levant
        luajitPackages.luacheck
        mcp-language-server
        (lib.lowPrio minikube) # Prefer the standalone kubectl.
        mypy
        namespace-cli
        nil
        nixfmt
        nixfmt-tree
        bash-language-server
        eslint
        pnpm
        prettier
        typescript-language-server
        vscode-langservers-extracted
        nodejs
        ocamlPackages.utop
        ocamlformat
        pgformatter
        pgmigrate
        php83
        # php83Packages.composer  # Temporary because LICENSE was erroneously added here and in prettier so they conflict paths.
        postgresql_17
        protobuf
        protoc-gen-go
        pyright
        ruff
        rustup
        selene
        semgrep
        shellcheck
        sqlint
        stack
        stylua
        lua-language-server
        tailwindcss-language-server
        tokei
        universal-ctags
        uv
        watchman # Needed for tsserver
        # wrangler  # Temporary because LICENSE was erroneously added here and in prettier so they conflict paths.
        yarn
        zig
        zls
      ];
    };

  musicBundle =
    { pkgs, lib, ... }:
    {
      imports = [
        ./music
        ./mpv
      ];

      home.packages =
        with pkgs;
        [
          flac
          mediainfo
          mkvtoolnix
          opus-tools
          yt-dlp
        ]
        ++ (
          if pkgs.stdenv.hostPlatform.isLinux then
            [
              beets
              plexamp
              puddletag
            ]
          else
            [ ]
        );
    };

  guiBundle =
    { pkgs, specialArgs, ... }:
    {
      imports = [
        ./kitty
      ];

      home.packages = with pkgs; [
        term-pass
      ];
    };

  linuxGuiBundle =
    { pkgs, specialArgs, ... }:
    {
      imports = [
        ./cursor
        ./mimetypes
        ./nsxiv
        ./user-dirs
        ./zathura
        ./zed
      ];

      home.packages = with pkgs; [
        arandr
        appimage-run
        brightnessctl
        chromium
        discord
        evince
        firefox
        gimp
        handy
        libnotify
        maim
        nautilus
        paprefs
        pavucontrol
        peek
        pulseaudio # for pactl
        remmina
        simplescreenrecorder
        slack
        speechd
        tor-browser
        vscode.fhs
        xbindkeys
        xdotool # For VimTex's forward search.
        xkill
        xwallpaper
        zoom-us
      ];
    };

  macGuiBundle =
    { pkgs, specialArgs, ... }:
    {
      imports = [
        ./aerospace
        ./ghostty
        ./karabiner
      ];
    };

  personalMachineBundle =
    { pkgs, ... }:
    {
      imports = [ ];

      home.packages = with pkgs; [
        anki
        calibre
        deluge
        nicotine-plus
        signal
        spotify
        telegram-desktop
        tremotesf
        typst
      ];
    };

  i3Bundle =
    { pkgs, specialArgs, ... }:
    {
      imports = [
        ./dunst
        ./fonts
        ./i3
        ./i3wsr
        ./keyrate
        ./picom
        ./polybar
        ./rofi
        ./theme
        ./xbindkeys
      ];

      home.packages = with pkgs; [
        bar-gpu
        bar-loadavg
        bar-now-playing
        bar-vpn
        brighten
        i3-clear-clipboard
        i3-lock
        i3-screenshot
        i3-yy
      ];
    };
}
