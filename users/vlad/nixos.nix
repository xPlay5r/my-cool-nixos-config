# nixos configuration

{
	lib,
	pkgs,
	inputs,
	...
}:
{
	imports = [
    ../../modules/nixos/flatpak.nix
		../../modules/nixos/keyd.nix
		../../modules/nixos/waydroid.nix
		../../modules/nixos/niri.nix
		../../modules/nixos/disk-management.nix
    ../../modules/nixos/postgresql.nix
		../../modules/nixos/gnome.nix
    ../../modules/nixos/inthernet-tools.nix
		../../modules/nixos/unzip.nix
		../../modules/nixos/manual.nix
		../../modules/nixos/python.nix
		../../modules/nixos/throne.nix
		../../modules/nixos/firefox.nix
		../../modules/nixos/nix-index.nix
		../../modules/nixos/garbage_collect.nix
	];
	# Define a user account. Don't forget to set a password with ‘passwd’.
	users.users."vlad" = {
		isNormalUser = true;
		description = "Владислав";
		extraGroups = [ "networkmanager" "wheel" "input" ];
	};

	nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
		"steam" "steam-unwrapped" "discord" "discord-unwrapped" "vista-fonts"
		"ventoy-gtk3"
	];

	nixpkgs.config.permittedInsecurePackages = [
		"ventoy-gtk3-1.1.18"
	];

	# https://nixos-and-flakes.thiscute.world/nixpkgs/overriding
	nixpkgs.overlays = let
		typy-input-pkg = inputs.typy.packages.${pkgs.system}.default;
	in [
		(final: prev: {
			typy-pkg = typy-input-pkg.overrideAttrs {
				postInstall = ''
					mkdir -p $out/share/typy
					cp $src/resources/lang/*.txt $out/share/typy/

					wrapProgram $out/bin/typy \
					--run "mkdir -p ~/.local/share/typy" \
					--run "cp -n $out/share/typy/*.txt ~/.local/share/typy/"
				'';
			};
		})	
	];

}

# vim:ts=2:
