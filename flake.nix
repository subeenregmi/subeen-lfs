{
  description = "subeen lfs flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
  };

  outputs = { nixpkgs, ... }: 
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell{
        name = "subeen";

        packages = with pkgs; [
          bash
          bc
          binutils
          coreutils
          diffutils
          file
          findutils
          gawk
          gcc
          gettext
          glibc
          gnugrep
          gzip
          m4
          man-db
          procps
          psmisc
          gnused
          shadow
          sysvinit
          gnutar
          util-linux
          zlib
          perl
        ];
      };
    };
}
