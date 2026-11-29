{ pkgs, lib, theme, colors, bar }: let
  frame = import ./frame.nix { inherit lib colors; };
  LOWER_NAME = lib.toLower bar;
  THEME_ID = "ctrldevil-${LOWER_NAME}";
  THEME_DIRS = [ "widgets" "opaque/widgets" "translucent/widgets" "solid/widgets" ];
  EVERY_PREFIX = [ "" "north-" "south-" "west-" "east-" "floating-" ];
  panelSvg = {
    A = null;
    B = frame.svg {
      prefixes = EVERY_PREFIX;
      sides = { bottom = "rule"; };
      brackets = false;
      margins = { top = 1; bottom = 3; left = 2; right = 2; };
    };
    C = import ./bracket-frame.nix { prefixes = EVERY_PREFIX; };
  }.${bar};
in
if panelSvg == null then null else pkgs.runCommand "nixsys-bar-theme-${LOWER_NAME}" { } ''
  target=$out/share/plasma/desktoptheme/${THEME_ID}
  mkdir -p $out/share/plasma/desktoptheme
  cp -r ${theme}/share/plasma/desktoptheme/ctrldevil $target
  chmod -R u+w $target
  sed -i 's/"Id": "ctrldevil"/"Id": "${THEME_ID}"/; s/"Name": "CTRLDEVIL"/"Name": "CTRLDEVIL ${bar}"/' $target/metadata.json
  ${lib.optionalString (bar == "C") ''sed -i 's/fill-opacity="0.12"/fill-opacity="0"/g; s/fill-opacity="0.09"/fill-opacity="0"/g; s/y="10" width="4" height="2"/y="11" width="4" height="1"/g; s#<rect x="[048]" y="11" width="4" height="1" fill="\#b8a46a" fill-opacity="1"/>##g; s#\(<g id="focus-top"><rect x="4" y="0" width="4" height="4" fill="\#b8a46a" fill-opacity="0"/>\)#\1<rect x="4" y="0" width="4" height="1" fill="\#b8a46a"/>#; s#\(<g id="focus-topleft"><rect x="0" y="0" width="4" height="4" fill="\#b8a46a" fill-opacity="0"/>\)#\1<rect x="0" y="0" width="4" height="1" fill="\#b8a46a"/>#; s#\(<g id="focus-topright"><rect x="8" y="0" width="4" height="4" fill="\#b8a46a" fill-opacity="0"/>\)#\1<rect x="8" y="0" width="4" height="1" fill="\#b8a46a"/>#' $target/widgets/tasks.svg''}
  for dir in ${lib.concatStringsSep " " THEME_DIRS}; do
    [ -d $target/$dir ] && cp ${pkgs.writeText "panel-background.svg" panelSvg} $target/$dir/panel-background.svg
  done
''
