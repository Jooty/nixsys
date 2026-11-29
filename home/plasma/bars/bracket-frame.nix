{ prefixes }: let
  FILL = "#22211d";
  BORDER = "#34332d";
  BRACKET = "#8c877a";
  MARGIN_VERTICAL = 8;
  MARGIN_HORIZONTAL = 15;

  rect = x: y: w: h: fill: ''<rect x="${toString x}" y="${toString y}" width="${toString w}" height="${toString h}" fill="${fill}"/>'';
  solid = x: y: w: h: rect x y w h FILL;
  line = x: y: w: h: rect x y w h BORDER;
  arm = x: y: w: h: rect x y w h BRACKET;
  ghost = x: y: w: h: rect x y w h "none";

  cells = {
    topleft = solid 4 4 6 6 + line 4 4 6 1 + line 4 4 1 6 + arm 0 0 10 1 + arm 0 0 1 10;
    top = ghost 10 0 4 4 + solid 10 4 4 6 + line 10 4 4 1;
    topright = solid 14 4 6 6 + line 14 4 6 1 + line 19 4 1 6 + arm 14 0 10 1 + arm 23 0 1 10;
    left = ghost 0 10 4 4 + solid 4 10 6 4 + line 4 10 1 4;
    center = solid 10 10 4 4;
    right = ghost 20 10 4 4 + solid 14 10 6 4 + line 19 10 1 4;
    bottomleft = solid 4 14 6 6 + line 4 19 6 1 + line 4 14 1 6 + arm 0 23 10 1 + arm 0 14 1 10;
    bottom = ghost 10 20 4 4 + solid 10 14 4 6 + line 10 19 4 1;
    bottomright = solid 14 14 6 6 + line 14 19 6 1 + line 19 14 1 6 + arm 14 23 10 1 + arm 23 14 1 10;
  };

  group = prefix: name: body: ''<g id="${prefix}${name}">${body}</g>'';
  hint = prefix: name: x: y: w: h: ''<rect id="${prefix}hint-${name}-margin" x="${toString x}" y="${toString y}" width="${toString w}" height="${toString h}" fill="#f0f"/>'';

  frame = prefix:
    builtins.concatStringsSep "" (builtins.attrValues (builtins.mapAttrs (group prefix) cells))
    + hint prefix "top" 10 (-10) 4 MARGIN_VERTICAL
    + hint prefix "bottom" 10 (-20) 4 MARGIN_VERTICAL
    + hint prefix "left" (-10) (-30) MARGIN_HORIZONTAL 4
    + hint prefix "right" (-10) (-40) MARGIN_HORIZONTAL 4;
in
''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="24" height="24">${builtins.concatStringsSep "" (map frame prefixes)}</svg>''
