{ config, lib, pkgs, ... }: {
  home.packages = with pkgs;
    [ claude-desktop ]
    ++ lib.optionals (!config.nixsys.laptop) [ discord github-desktop ];
}
