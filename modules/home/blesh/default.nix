{
	config,
	pkgs,
	...
}: let
	ln = path:
		config.lib.file.mkOutOfStoreSymlink ("${config.home.homeDirectory}/nix/dotfiles/" + path);
in {
	home.packages = with pkgs; [
		blesh
	];
	home.file.".blerc".source = ln ".blerc";
}
# vim:ts=2:
