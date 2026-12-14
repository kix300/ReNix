{
  description = "RE Nix Vm";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    kixvim.url = "github:kix300/KixVim";
  };

  outputs =
    { nixpkgs, kixvim, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      # nixos-rebuild build-vm --flake ".#ReNix"
      renix = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./configuration.nix
          kixvim.nixosModules.default
        ];
      };
      images = renix.config.system.build.images;

      mkApp = name: runtimeInputs: text: {
        type = "app";
        program = nixpkgs.lib.getExe (
          pkgs.writeShellApplication {
            inherit name runtimeInputs text;
          }
        );
      };
    in
    {
      nixosConfigurations.ReNix = renix;

      apps.${system} = {
        # nixos-rebuild build-image --flake .#ReNix --image-variant virtualbox
        # nix run .#vbox -- NOM
        vbox = mkApp "renix-vbox" [ ] ''
          				name=''${1:?usage: nix run .#vbox -- NOM}
          			VBoxManage import ${images.virtualbox}/*.ova --vsys 0 --vmname "$name"
          													VBoxManage modifyvm "$name" --memory 4096 --cpus 4
          													VBoxManage snapshot "$name" take propre
          													'';

        # nixos-rebuild build-image --flake .#ReNix --image-variant qemu
        # nix run .#virt -- NOM
        virt = mkApp "renix-virt" [ pkgs.virt-manager pkgs.libvirt ] ''
          name=''${1:?usage: nix run .#virt -- NOM}
          disk="/var/lib/libvirt/images/$name.qcow2"
          if sudo test -e "$disk"; then echo "$disk existe déjà"; exit 1; fi
          sudo install -m 600 ${images.qemu}/*.qcow2 "$disk"
          virt-install --connect qemu:///system --name "$name" --import \
          --memory 4096 --vcpus 4 --disk "path=$disk,bus=virtio" \
          --osinfo detect=on,require=off --video virtio \
          --graphics spice,clipboard.copypaste=no,filetransfer.enable=no \
          --noautoconsole --noreboot
          virsh -c qemu:///system snapshot-create-as "$name" propre
        '';
      };
    };
}
