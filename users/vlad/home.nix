# home.nix

# https://www.chrisportela.com/posts/home-manager-flake/
# home-configuration.nix(5)
# https://learngitbranching.js.org/

{
	pkgs,
	lib,
	...
}:
{
	imports = [
		# files
		../../modules/home/folders

		# wm
		../../modules/home/niri
		../../modules/home/gtk-dconf-cursor-settings
		../../modules/home/awww
		../../modules/home/anyrun
		../../modules/home/swaync
		../../modules/home/swaylock+swayidle
		../../modules/home/niri/waybar-tray-applets.nix

		# gui
		../../modules/home/kitty
		../../modules/home/nemo
		../../modules/home/imv
		../../modules/home/mpv

		# cli
		../../modules/home/bash
		../../modules/home/blesh
    ../../modules/home/emacs
    # ../../modules/home/carbonyl
		../../modules/home/starship
		../../modules/home/fastfetch
		../../modules/home/nvim
		../../modules/home/monkeytype
    ../../modules/home/ffmpeg

		# windows
		../../modules/home/wine
	];

	home.username = "vlad";
	home.homeDirectory = lib.mkForce "/home/vlad/";    

	programs.git = {
		enable = true;
		package = pkgs.gitFull;
		settings = {
			user.name = "xPlay5r";
			credential.helper = "store";
		};
	};

	home.stateVersion = "26.05"; # Comment out for error with "latest" version
	programs.home-manager.enable = true;

	# Я не смог придумать хороое разделение в новый файл для списка программ
	# TODO придумать
	home.packages = with pkgs; [
# gui
steam
# mindustry
telegram-desktop
zathura
# bristol
prismlauncher
hyperspeedcube
obs-studio
brave
gimp
inkscape
blender
libreoffice
pavucontrol
nwg-look # для проверки темы
dconf-editor

# для wm
gnome-tweaks
wl-clipboard brightnessctl
playerctl
wl-gammactl wooz
	];
}

# vim:ts=2:
