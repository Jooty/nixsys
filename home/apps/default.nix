{ config, lib, pkgs, ... }: {
  home.packages = lib.optionals (!config.nixsys.laptop) [ pkgs.claude-desktop pkgs.discord pkgs.github-desktop ];
}
