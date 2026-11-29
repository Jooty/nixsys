{ pkgs, ... }: {
  programs.fish = {
    enable = true;
    shellAliases = {
      ls = "eza -al --color=always --group-directories-first --icons=always";
      la = "eza -a --color=always --group-directories-first --icons=always";
      ll = "eza -l --color=always --group-directories-first --icons=always";
      lt = "eza -aT --color=always --group-directories-first --icons=always";
      tarnow = "tar -acf ";
    };
    functions = {
      fish_greeting = "";
      backup = {
        argumentNames = "filename";
        body = "cp $filename $filename.bak";
      };
      history = "builtin history --show-time='%F %T ' $argv";
      copy = ''
        set count (count $argv | tr -d \n)
        if test "$count" = 2; and test -d "$argv[1]"
            set from (echo $argv[1] | string trim --right --chars=/)
            set to (echo $argv[2])
            command cp -r $from $to
        else
            command cp $argv
        end
      '';
    };
    interactiveShellInit = ''
      set -x MANROFFOPT "-c"
      set -x MANPAGER "sh -c 'col -bx | bat -l man -p'"
      fish_add_path ~/.local/bin ~/.cargo/bin
    '';
  };

  programs.starship = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ../../config/starship.toml);
  };

  home.packages = with pkgs; [ eza bat ];
}
