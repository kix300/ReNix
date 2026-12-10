{ config, pkgs, ... }:

let
pkgs = import nixpkgs {
	inherit system;
	config.allowUnfree = true; 
};
in
{
	environment.systemPackages = with pkgs; [
		wireshark
		tcpdump
		mitmproxy
		burpsuite
		zeek
		suricata

		ghidra
		radare2
		cutter
		binwalk
		binutils
		file

		peframe
		strace
		ltrace

		yara
		capa

		python3
		jq
		curl
		wget
		hexedit

		btop
		vim
		nautilus
		alacritty
		fuzzel
		wl-clipboard
		swaybg
		mako
	];


	nixpkgs.config.allowUnfree = true;
}
