{
  config,
  lib,
  pkgs,
  ...
}:
{

  home.username = "actualpanda";
  home.homeDirectory = "/home/actualpanda";

  home.stateVersion = "26.11";
  home.backupFileExtension = "backup";

  home.packages = [
    pkgs.btop
    pkgs.fd
    pkgs.legcord
    pkgs.nil
    pkgs.nixfmt
    pkgs.ripgrep
    pkgs.stylua
    pkgs.tree-sitter
    pkgs.zls
  ];
  programs.bash = {
    enable = true;
  };

  programs.home-manager.enable = true;

  programs.git = {
    enable = true;
    settings.user.name = "actualpanda";
    settings.user.email = "robertosheagamedev@gmail.com";
  };

  services.mako.enable = true;

  services.cliphist = {
    enable = true;
    systemdTargets = [ "config.wayland.systemd.target" ];
    extraOptions = [
      "-max-dedupe-search"
      "10"
      "-max-items"
      "500"
    ];
  };

  home.file = {
    ".config/nvim" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/actualpanda/.local/state/dotfiles/nvim";
    };
    ".config/tmux" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/actualpanda/.local/state/dotfiles/tmux";
    };
    ".config/alacritty" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/actualpanda/.local/state/dotfiles/alacritty";
    };
  };
}
