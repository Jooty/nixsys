{ lib, ... }: {
  options.nixsys = {
    bar = lib.mkOption {
      type = lib.types.enum [ "A" "B" "C" ];
      default = "C";
      description = "Which top bar: A status line, B status line with workspace strip and gold rule, C floating bar with corner brackets.";
    };
    laptop = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Laptop profile: battery, brightness and Wi-Fi in the tray and a lighter app set.";
    };
    desktops = lib.mkOption {
      type = lib.types.ints.positive;
      default = 4;
      description = "Virtual desktops, shown as squares in the top bar.";
    };
    label = lib.mkOption {
      type = lib.types.str;
      default = "NIXSYS";
      description = "Machine name shown at the left of the top bar.";
    };
  };
}
