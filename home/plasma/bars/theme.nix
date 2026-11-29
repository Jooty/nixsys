{ pkgs, lib, theme, colors, bar }: let
  frame = import ./frame.nix { inherit lib colors; };
  LOWER_NAME = lib.toLower bar;
  THEME_ID = "ctrldevil-${LOWER_NAME}";
  THEME_DIRS = [ "widgets" "opaque/widgets" "translucent/widgets" "solid/widgets" ];
  EVERY_PREFIX = [ "" "north-" "south-" "west-" "east-" "floating-" ];
  hairline = "hair";
  panelSvg = {
    A = null;
    B = frame.svg {
      prefixes = EVERY_PREFIX;
      sides = { bottom = "rule"; };
      brackets = false;
      margins = { top = 1; bottom = 3; left = 2; right = 2; };
    };
    C = frame.svg {
      prefixes = EVERY_PREFIX;
      sides = { top = hairline; bottom = hairline; left = hairline; right = hairline; };
      brackets = true;
      margins = { top = 4; bottom = 4; left = 6; right = 6; };
    };
  }.${bar};
in
if panelSvg == null then null else pkgs.runCommand "nixsys-bar-theme-${LOWER_NAME}" { } ''
  target=$out/share/plasma/desktoptheme/${THEME_ID}
  mkdir -p $out/share/plasma/desktoptheme
  cp -r ${theme}/share/plasma/desktoptheme/ctrldevil $target
  chmod -R u+w $target
  sed -i 's/"Id": "ctrldevil"/"Id": "${THEME_ID}"/; s/"Name": "CTRLDEVIL"/"Name": "CTRLDEVIL ${bar}"/' $target/metadata.json
  for dir in ${lib.concatStringsSep " " THEME_DIRS}; do
    [ -d $target/$dir ] && cp ${pkgs.writeText "panel-background.svg" panelSvg} $target/$dir/panel-background.svg
  done
''
