{ config, pkgs, ... }:

{
  imports = [
    ./emacs
    ./bash
    ./fish
    ./git
    ./linux-kernel-dev.nix
    ./haskell.nix
    #./helix
    ./home-manager.nix
    ./nixpkgs
    ./nvim
    ./misc-dev.nix
    ./secrets.nix
    ./aws.nix
    ./iroh-ssh.nix
    ./dark-mode.nix
  ];

  systemd.user.startServices = true;

  home.username = "jcericson";
  home.homeDirectory = "/${if pkgs.stdenv.hostPlatform.isDarwin then "Users" else "home"}/${config.home.username}";
}
