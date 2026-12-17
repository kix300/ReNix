{
  pkgs,
  modulesPath,
  ...
}:
{
  imports = [
    ./packages/default.nix
  ];
  services = {
    desktopManager.gnome.enable = true;
    displayManager = {
      autoLogin = {
        enable = true;
        user = "renix";
      };
      defaultSession = "gnome";
    };
    xserver = {
      enable = true;
      displayManager.lightdm.enable = true;
    };
  };
  # My nixos
  kixvim.enable = true;

  users = {
    groups.admin = { };
    users = {
      renix = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
        initialPassword = "renix";
        group = "admin";
      };
    };
  };
  nixpkgs.overlays = [
    (final: prev: {
      lkl = prev.lkl.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          				substituteInPlace tools/lkl/cptofs.c \
          					--replace-fail "mem=100M" "mem=1024M"
          			'';
      });
    })
  ];
  image.modules.virtualbox = {
    virtualisation.diskSize = 60 * 1024; # en Mo
  };
  image.modules.qemu = {
    imports = [ (modulesPath + "/profiles/qemu-guest.nix") ];
    boot.initrd.availableKernelModules = [
      "virtio_blk"
      "virtio_pci"
      "virtio_scsi"
      "ahci"
      "sd_mod"
    ];
    boot.growPartition = true;
    virtualisation.diskSize = 20 * 1024;
    services.qemuGuest.enable = true;
    services.spice-vdagentd.enable = true;
  };

  programs = {
    zoxide = {
      enable = true;
    };
    git = {
      enable = true;
    };
    fish = {
      enable = true;
    };
    bash.interactiveShellInit = ''
      if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
      then
        shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
        exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
      fi
    '';
    yazi = {
      enable = true;
    };
    firefox = {
      enable = true;
    };
  };

  virtualisation = {
    virtualbox = {
      guest = {
        enable = true;
        dragAndDrop = true;
      };
    };
    vmVariant = {
      virtualisation = {
        memorySize = 4096;
        cores = 4;
        graphics = true;
        qemu.options = [
          "-vga none"
          "-device virtio-vga"
          "-display gtk,gl=off,grab-on-hover=on"
        ];
      };
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      common = {
        default = [ "gtk" ];
      };
    };
  };
  system.stateVersion = "26.06";

}
