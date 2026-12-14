{
  pkgs,
  ...
}:
{
  nixpkgs.config.allowUnfree = true;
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

    # peframe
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

}
