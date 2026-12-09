{
	pkgs,
	config,
	...
}: let
	ln = path:
		config.lib.file.mkOutOfStoreSymlink ("${config.home.homeDirectory}/nix/dotfiles/" + path);
in {
	xdg.configFile."starship.toml".source = ln "starship.toml";

	home.packages = with pkgs; [
		starship
	];
}
# vim:ts=2:

