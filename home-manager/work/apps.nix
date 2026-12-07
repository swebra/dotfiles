{pkgs, ...}: {
  home.packages = with pkgs; [
    slack
    libreoffice # I don't love the QT breeze styling with libreoffice-qt
  ];

  # Onlyoffice, zoom, etc. as NixOS modules for their extra support
}
