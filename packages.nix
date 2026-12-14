{ config, lib, pkgs, claude-desktop, rimsort, spicetify-nix, ... }:

{
	#### TODO - Update to 26.11. Last push prior to switch to 26.11: 2026 Dec. 14
    nixpkgs.config.allowUnfree = true;
	environment.sessionVariables.XDG_DATA_DIRS = [ "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}" ];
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
		cava zenity gnome-themes-extra nautilus-python gnomeExtensions.gtk4-desktop-icons-ng-ding
		###                  TOOLS AND UTILITIES

		# wine
		wineWow64Packages.full winetricks protontricks
		# cli file-browsing
		file rclone
		# other cli tools
		xrandr pciutils neovim git ollama fastfetch htop edid-decode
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
		lutris steam-run steamcmd #epic-games-launcher 
		rimsort.packages.${pkgs.stdenv.hostPlatform.system}.default
		# development (IDEs)
		vscodium jetbrains.idea postman alpaca github-desktop virt-manager beekeeper-studio opencode opencode-desktop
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
			# JavaFX natives (Maven openjfx jars)
			gtk3 glib gdk-pixbuf pango cairo freetype fontconfig libGL
			libx11 libxext libxrender libxtst libxi libxxf86vm libxrandr
		]; # thanks claude I'm not touching this 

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
		kdeconnect = {
			enable = true;
			package = pkgs.gnomeExtensions.gsconnect;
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
		dejavu_fonts
		noto-fonts
		liberation_ttf
	];
	fonts.fontconfig.enable = true;

	virtualisation = {
		docker.enable = true;
		libvirtd.enable = true;
		spiceUSBRedirection.enable = true;
	};

	

}

	

	

