{
  pkgs,
  ...
}:
{
  nixpkgs.config.allowUnfree = true;

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
      openssl
    ];
  };

  environment.systemPackages = with pkgs; [
    # --- Réseau ---
    wireshark
    tcpdump
    mitmproxy
    burpsuite
    zeek
    suricata
    netcat-openbsd
    socat

    # --- Désassembleurs / décompilateurs ---
    ghidra
    radare2
    rizin
    cutter
    imhex

    # --- Débogage dynamique ---
    gdb
    pwndbg
    strace
    ltrace
    valgrind

    # Débogage avancé
    rr
    lldb
    uftrace
    bpftrace

    # --- Analyse statique / ELF ---
    binutils # objdump, readelf, nm, strings...
    elfutils
    file
    binwalk
    checksec
    patchelf
    upx
    xxd
    hexyl
    hexedit

    # Exploitation / pwn
    pwninit
    one_gadget
    z3
    detect-it-easy
    radare2
    frida-tools

    # --- Compilation / assembleur ---
    gcc
    gnumake
    nasm
    yasm
    pkg-config

    # --- Malware / signatures ---
    yara
    capa

    # --- Python avec outils de reverse ---
    (python3.withPackages (
      ps: with ps; [
        pwntools
        capstone
        keystone-engine
        unicorn
        ropgadget
        pyelftools
      ]
    ))

    # Android / Java (si besoin)
    jadx
    apktool

    # Confort terminal
    tmux
    ripgrep
    fd
    bat
    eza
    fzf

    # --- Divers ---
    jq
    curl
    wget
    btop
    vim
    nautilus
    alacritty
    fuzzel
    wl-clipboard
    swaybg
    mako
  ];
}
