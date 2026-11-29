{ pkgs, ... }: {
  home.packages = with pkgs; [
    python3
    nodejs
    gcc
    cargo
    rustc
    rust-analyzer
  ];
}
