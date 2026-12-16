{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
      intel-compute-runtime
    ];
  };

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "steam"
      "steam-unwrapped"
      "discord"
      "discord-unwrapped"
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelParams = [
    "quiet"
    "splash"
    # so my laptop keyboard will work
    "i8042.nopnp=1"
    "i8042.dumbkbd=1"
    "i915.force_probe=fd80"
  ];

  networking = {
    hostName = "GLaDOS";
    networkmanager = {
      enable = true;
      plugins = with pkgs; [
        networkmanager-openvpn
      ];
    };
  };

  time.timeZone = "Europe/Dublin";

  i18n.defaultLocale = "en_IE.UTF-8";

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
    kate
    kmail
    konsole
    kontact
    ktnef
    merkuro
    plasma-browser-integration
  ];

  services = {
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
    xserver = {
      enable = true;
      xkb = {
        layout = "ie";
      };
      videoDrivers = [ "modesetting" ];
    };

    pipewire = {
      enable = true;
      pulse.enable = true;
    };

    libinput.enable = true;

    openssh.enable = true;
  };

  users.users.actualpanda = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    initialPassword = "pw123";
    packages = with pkgs; [
      tree
    ];
  };

  programs = {
    firefox.enable = true;
    steam = {
      enable = true;
      package = pkgs.steam.override {
        extraArgs = "-cef-disable-gpu-compositing";
      };
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
    ssh.startAgent = true;
  };

  environment.systemPackages = with pkgs; [
    alacritty
    clang
    gcc
    neovim
    nerd-fonts._0xproto
    llvm
    openssh
    openvpn
    rustup
    tmux
    unzip
    vim
    wget
    wl-clipboard
  ];

  system.stateVersion = "26.11";
}
