{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.nasm
    pkgs.binutils
    pkgs.dosbox
 ];

  shellHook = ''
  '';
}
