{
	pkgs,
	...
}:
{
	home.packages = [
		(pkgs.callPackage ./carbonyl-package.nix { })
	];
}
# vim:ts=2:

