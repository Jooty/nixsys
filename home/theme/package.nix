{ pkgs, inputs }:
pkgs.callPackage "${inputs.gestalt}/desktop/kde/package.nix" { }
