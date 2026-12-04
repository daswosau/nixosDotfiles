{ config, lib, pkgs, claude-desktop, rimsort,  opencode, spicetify-nix, ... }:

{
    nixpkgs.config.allowUnfree = true;
	services.flatpak.enable = false;
    nix.settings.experimental-features = [ "nix-command" "flakes" ];

	environment.systemPackages = with pkgs; [
		
        ###               DEVELOPMENT TOOLS, DEPENDENCIES AND LIBRARIES

		# web-related cli programs
 		wget curl avahi
		# packaging and compressing cli tools
		unzip unrar ripgrep
		# building tools and compilers
		meson ninja pkgconf
		# JAVA-related
		scenebuilder maven libGL
		# C-related
		gcc gnumake gdb cmake glibc
		# JS-related
		nodejs
		# PYTHON-related
		python3 uv
		# dependencies/gnome
		cava zenity gnome-themes-extra nautilus-python 
		###                  TOOLS AND UTILITIES

		# wine
		wineWow64Packages.full winetricks protontricks
		# cli file-browsing
		file rclone
		# other cli tools
		xrandr pciutils neovim git ollama fastfetch htop
		# virtual machine stuff
		qemu
		qemu_kvm
		qemu-utils
		virtiofsd
		###                  APPLICATIONS

		# browsers
		brave firefox librewolf kiwix kiwix-tools
		# internet contact
		discord signal-desktop session-desktop
		# music-related
		vlc puddletag
		#(pkgs.spotify.overrideAttrs (oldAttrs: {
		#	postInstall = (oldAttrs.postInstall or "") + ''
		#	wrapProgram $out/bin/spotify --set NIXOS_OZONE_WL "0"
		#	'';
		#}))
		# gaming
		lutris steam-run steamcmd
		rimsort.packages.${pkgs.stdenv.hostPlatform.system}.default
		# development (IDEs)
		vscodium jetbrains.idea postman alpaca github-desktop virt-manager beekeeper-studio 
		(claude-desktop.packages.${stdenv.hostPlatform.system}.claude-desktop.override {
			nodePackages = { inherit (pkgs) asar; };
		})
		opencode.packages.${pkgs.stdenv.hostPlatform.system}.default
		# graphics
		pinta krita upscayl davinci-resolve audacity obs-studio subtitleedit
		# note-taking and office work
		onlyoffice-desktopeditors obsidian foliate
		# torrent and file transfer
		qbittorrent nicotine-plus syncthing
		# monitoring & management
		mission-center gsmartcontrol gparted timeshift gnome-tweaks

		


		

 	];


	programs = {
		nix-ld.enable = true;
		nix-ld.libraries = with pkgs; [
			# Add any missing dynamic libraries for unpackaged programs
			# here, NOT in environment.systemPackages
		];

		steam = {
			enable = true;
			extraCompatPackages = with pkgs; [
				proton-ge-bin
			];
		};
		localsend = {
			enable = true;
		};
		java = {
			enable = true;
			package = (pkgs.jdk21.override { enableJavaFX = true; });
		};
		fish = {
			enable = true;
		};
		virt-manager = {
			enable = true;
		};
		spicetify =
			let
				spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
			in
			{
				enable = true;
				enabledExtensions = with spicePkgs.extensions; [
					adblockify
					hidePodcasts
					fullAppDisplay
				];
				# keeps your Ozone/Wayland workaround
				spotifyPackage = pkgs.spotify.overrideAttrs (oldAttrs: {
					postInstall = (oldAttrs.postInstall or "") + ''
						wrapProgram $out/bin/spotify --set NIXOS_OZONE_WL "0"
					'';
				});
		};
	};

    programs.dconf.profiles.user.databases = [{
		settings = {
			"org/gnome/shell" = {
				disable-user-extensions = false;
				enabled-extensions = [
				"middle-click-expose@bitboxer.codeberg.org"
				"scroll-workspaces@gfxmonk.net"
				"dynamic-music-pill@andbal"
				"preserve-battery-health@marcosdalvarez.org"
				"Bluetooth-Battery-Meter@maniacx.github.com"
				"middleclickclose@paolo.tranquilli.gmail.com"
				"Hide_Activities@shay.shayel.org"
				"touchpad-speed-control@ritesh"
				"caffeine@patapon.info"
				"hibernate-power-menu@arnakazim"
				"active-app-indicator@morhenac"
				"appindicatorsupport@rgcjonas.gmail.com"
				"appindicator-quicksetting@vazark.github.io"
				];
			};
		};
	}];

	fonts.packages = with pkgs; [
		lato
		corefonts
		vista-fonts
	];

	virtualisation = {
		docker.enable = true;
		libvirtd.enable = true;
		spiceUSBRedirection.enable = true;
	};

	

}

	

	

