{
	pkgs,
	...
}:
{
	home.packages = [
		(pkgs.callPackage ./nvim-package.nix { })
	];
}
# vim:ts=2:
