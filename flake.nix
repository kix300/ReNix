{
	description = "RE Nix Vm";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
	};

	outputs = { nixpkgs, ...}:
		let
		system = "x86_64-linux";
	in
	{
		# nixos-rebuild build-vm --flake ".#ReNix"
		nixosConfigurations.ReNix= nixpkgs.lib.nixosSystem {
			inherit system;
			modules = [
				./configuration.nix
			];
		};
	};
}

