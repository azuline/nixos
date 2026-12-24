{ pkgs, ... }:

{
  services = {
    xserver = {
      enable = true;
      desktopManager.xterm.enable = false;
      dpi = 172;
      windowManager.i3.enable = true;
      # Set this on the X server rather than once at i3 startup so it remains
      # the default when keyboards are reattached or the machine resumes.
      autoRepeatDelay = 250;
      autoRepeatInterval = 40; # 25 repeats per second.
      videoDrivers = [ "modesetting" ];
      deviceSection = ''
        Option "DRI" "3"
      '';
      xkb = {
        layout = "us";
        options = "altwin:swap_lalt_lwin,caps:escape_shifted_capslock";
      };
      # An InputClass rather than session commands, so the settings survive the
      # device being re-added, as happens during nixos-rebuild.
      inputClassSections = [
        ''
          Identifier "trackpoint wheel emulation"
          MatchProduct "TPPS/2 Elan TrackPoint"
          Option "EmulateWheel" "true"
          Option "EmulateWheelButton" "2"
          Option "XAxisMapping" "6 7"
          Option "YAxisMapping" "4 5"
        ''
      ];
    };
    # Disable libinput because I don't want to use the touchpad.
    libinput.enable = false;
    displayManager = {
      defaultSession = "none+i3";
      # It's fine to enable autologin since we have disk encryption.
      autoLogin = {
        enable = true;
        user = "blissful";
      };
    };
  };

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      mesa
      intel-media-driver # VA-API for Broadwell+ Intel GPUs (iHD)
    ];
  };

  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ anthy ];
  };
  environment.sessionVariables = {
    GTK_IM_MODULE = "ibus";
    QT_IM_MODULE = "ibus";
    XMODIFIERS = "@im=ibus";
    # Make ibus work with Kitty.
    GLFW_IM_MODULE = "ibus";
    # VA-API hardware video acceleration.
    LIBVA_DRIVER_NAME = "iHD";
    MOZ_DISABLE_RDD_SANDBOX = "1";
  };

  # https://github.com/NixOS/nixpkgs/issues/401891
  programs.i3lock = {
    enable = true;
    package = pkgs.i3lock-color;
  };
  security.pam.services.i3lock-color.enable = true;

  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };

  fonts.fontconfig.defaultFonts = {
    serif = [
      "EB Garamond"
      "Noto Serif CJK SC"
      "Noto Serif CJK JP"
      "Noto Serif CJK KR"
      "Noto Serif CJK TC"
      "Noto Serif CJK HK"
    ];
    sansSerif = [
      "Roboto"
      "Noto Sans CJK SC"
      "Noto Sans CJK JP"
      "Noto Sans CJK KR"
      "Noto Sans CJK TC"
      "Noto Sans CJK HK"
    ];
    monospace = [ "Source Code Pro" ];
  };

  hardware.bluetooth.enable = true;

  services.gvfs.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.upower.enable = true;
  services.blueman.enable = true;

  # Printing.
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
    wireplumber = {
      enable = true;
      extraConfig."10-bluez" = {
        "monitor.bluez.properties" = {
          # Only A2DP roles (no headset roles). Use laptop mic.
          "bluez5.roles" = [
            "a2dp_sink"
            "a2dp_source"
          ];
          # Make sure HFP backends are off so it can't fall back
          "bluez5.hfphsp-backend" = "none";
        };
      };
    };
  };

  programs.dconf.enable = true;
  programs.seahorse.enable = true;
  programs.bazecor.enable = true;
}
