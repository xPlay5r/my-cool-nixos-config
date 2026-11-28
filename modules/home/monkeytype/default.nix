{
	pkgs,
	config,
	...
}: let
	ln = path:
		config.lib.file.mkOutOfStoreSymlink ("${config.home.homeDirectory}/nix/dotfiles/" + path);
in {
	xdg.configFile."typy".source = ln "typy";
	xdg.configFile."typy".recursive = true;

	# nixpkg overlay defined in users/vlad/nixos.nix
	# it wouldn't let me define it here because home-manager's
	# pkgs are currently following nix

	home.packages = with pkgs; [
		typy-pkg
	];
}
# vim:ts=2:
