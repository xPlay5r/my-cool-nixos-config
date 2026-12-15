{
	pkgs,
	...
}: let
	# https://wiki.nixos.org/wiki/Neovim/en
	nvim-fhs = {
	  buildFHSEnv,
	  writeShellScript,
	  neovim,
	}:
		buildFHSEnv {
		  name = "nvim";
		  targetPkgs = pkgs: [ neovim ]
        ++ (with pkgs; [
          cargo
          clang
          luarocks
          lua5_1
        ]);
		
		  runScript = writeShellScript "nvim-fhs.sh" ''
		    exec ${neovim}/bin/nvim "$@"
		  '';
		};
in {
	home.packages = with pkgs; [
		(pkgs.callPackage nvim-fhs { })
	];
}
# vim:ts=2:
