{
  lib,
  writeShellScript,
  wrapNeovimUnstable,
  neovim-unwrapped,
  lua5_1,
  luarocks,
  clang-tools,
  gcc,
  pkg-config,
  cargo,
  buildFHSEnv,
  bundled ? false,
}: let
  nvim = let
    extraPackages = [
      # Rocks.nvim deps
      lua5_1
      luarocks
      pkg-config
      cargo
      clang-tools
      gcc
    ];
  in wrapNeovimUnstable neovim-unwrapped {
      withPython3 = false;
      withRuby = false;
      withNodeJs = false;

      extraLuaPackages = p:
        with p; [
          magick
        ];

      inherit extraPackages;

      customRC =
        if bundled
        then ''
          set runtimepath^=${../../.}
          source ${../../.}/init.lua
        ''
        else ''
          set runtimepath^=~/.nvim
          set runtimepath-=~/.config/nvim
          source ~/.nvim/init.lua
        '';
    }
    // {
      wrapperArgs = [
        "--prefix"
        "PATH"
        ":"
        "${lib.makeBinPath extraPackages}"
      ];
    };
in
  buildFHSEnv {
    name = "nvim";
    targetPkgs = pkgs: [
      nvim
    ];

  runScript = writeShellScript "nvim-fhs.sh" ''
    exec ${neovim-unwrapped}/bin/nvim "$@"
  '';
  }

