{
  pkgs,
  ...
}:
{
  programs.emacs = {
    enable = true;
    package = pkgs.emacs-nox;
    extraPackages = epkgs: [
      epkgs.kkp
      (epkgs.trivialBuild {
        pname = "kitty-graphics";
        version = "0.4.0";
        src = pkgs.fetchFromGitHub {
          owner = "cashmeredev";
          repo = "kitty-graphics.el";
          rev = "v0.4.0";
          # hash = pkgs.lib.fakeHash;
          hash = "sha256-YsC68WiGhWq0R/Rt2TVnQwn8LuIeel4GIXARMU/0U/c=";
        };
      })
    ];
  };

  home.file.".emacs".text = ''
    (require 'kpp)
    (global-kkp-mode 1)
    (xterm-mouse-mode 1)

    (use-package kitty-graphics
      :custom
      (kitty-graphics-enable-video t)
      :config
      (kitty-graphics-setup))
  '';

  services.emacs = {
    enable = true;
    client.enable = true;
    client.arguments = [ "-t" ];
  };

  programs.kitty.keybindings = {
    "kitty_mod+e" = ''launch --type=overlay emacsclient -t -a ""'';
  };
}
