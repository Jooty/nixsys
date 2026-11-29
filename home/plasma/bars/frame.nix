{ lib, colors }: let
  GRID_SIZE = 24;
  CORNER_SIZE = 6;
  FRAME_FILL_OPACITY = "0.92";
  HAIRLINE_OPACITY = ".6";
  HAIRLINE_THICKNESS = 1;
  RULE_THICKNESS = 2;
  BRACKET_THICKNESS = 1.5;
  FAR_EDGE = GRID_SIZE - CORNER_SIZE;
  MIDDLE_SIZE = GRID_SIZE - 2 * CORNER_SIZE;

  cells = {
    center = { x = CORNER_SIZE; y = CORNER_SIZE; w = MIDDLE_SIZE; h = MIDDLE_SIZE; sides = [ ]; };
    top = { x = CORNER_SIZE; y = 0; w = MIDDLE_SIZE; h = CORNER_SIZE; sides = [ "top" ]; };
    bottom = { x = CORNER_SIZE; y = FAR_EDGE; w = MIDDLE_SIZE; h = CORNER_SIZE; sides = [ "bottom" ]; };
    left = { x = 0; y = CORNER_SIZE; w = CORNER_SIZE; h = MIDDLE_SIZE; sides = [ "left" ]; };
    right = { x = FAR_EDGE; y = CORNER_SIZE; w = CORNER_SIZE; h = MIDDLE_SIZE; sides = [ "right" ]; };
    topleft = { x = 0; y = 0; w = CORNER_SIZE; h = CORNER_SIZE; sides = [ "top" "left" ]; };
    topright = { x = FAR_EDGE; y = 0; w = CORNER_SIZE; h = CORNER_SIZE; sides = [ "top" "right" ]; };
    bottomleft = { x = 0; y = FAR_EDGE; w = CORNER_SIZE; h = CORNER_SIZE; sides = [ "bottom" "left" ]; };
    bottomright = { x = FAR_EDGE; y = FAR_EDGE; w = CORNER_SIZE; h = CORNER_SIZE; sides = [ "bottom" "right" ]; };
  };

  rect = x: y: w: h: fill: opacity: ''<rect x="${toString x}" y="${toString y}" width="${toString w}" height="${toString h}" fill="${fill}"${lib.optionalString (opacity != null) " fill-opacity=\"${opacity}\""}/>'';

  edgeRect = cell: side: kind: let
    thickness = if kind == "rule" then RULE_THICKNESS else HAIRLINE_THICKNESS;
    fill = if kind == "rule" then colors.accent else colors.faint;
    opacity = if kind == "rule" then null else HAIRLINE_OPACITY;
  in
    if side == "top" then rect cell.x cell.y cell.w thickness fill opacity
    else if side == "bottom" then rect cell.x (cell.y + cell.h - thickness) cell.w thickness fill opacity
    else if side == "left" then rect cell.x cell.y thickness cell.h fill opacity
    else rect (cell.x + cell.w - thickness) cell.y thickness cell.h fill opacity;

  bracketArms = cell: let
    atTop = lib.elem "top" cell.sides;
    atLeft = lib.elem "left" cell.sides;
    horizontalY = if atTop then cell.y else cell.y + cell.h - BRACKET_THICKNESS;
    verticalX = if atLeft then cell.x else cell.x + cell.w - BRACKET_THICKNESS;
  in
    rect cell.x horizontalY cell.w BRACKET_THICKNESS colors.accent null
    + rect verticalX cell.y BRACKET_THICKNESS cell.h colors.accent null;

  isCorner = cell: lib.length cell.sides == 2;

  group = { prefix, sides, brackets, ... }: name: cell: let
    edges = lib.concatMapStrings (side: lib.optionalString (sides.${side} or null != null) (edgeRect cell side sides.${side})) cell.sides;
    arms = lib.optionalString (brackets && isCorner cell) (bracketArms cell);
  in
    ''<g id="${prefix}${name}">${rect cell.x cell.y cell.w cell.h colors.bg FRAME_FILL_OPACITY}${edges}${arms}</g>'';

  hint = prefix: name: index: w: h: ''<rect id="${prefix}hint-${name}-margin" x="${if lib.hasPrefix "left" name || lib.hasPrefix "right" name then "-10" else "10"}" y="${toString (-10 * index)}" width="${toString w}" height="${toString h}" fill="#f0f"/>'';

  hints = prefix: margins: lib.concatStrings [
    (hint prefix "top" 1 4 margins.top)
    (hint prefix "bottom" 2 4 margins.bottom)
    (hint prefix "left" 3 margins.left 4)
    (hint prefix "right" 4 margins.right 4)
  ];

  prefixed = args: lib.concatStrings (lib.mapAttrsToList (group args) cells) + hints args.prefix args.margins;
in {
  svg = { prefixes, sides, brackets, margins }: ''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${toString GRID_SIZE} ${toString GRID_SIZE}" width="${toString GRID_SIZE}" height="${toString GRID_SIZE}">${lib.concatMapStrings (prefix: prefixed { inherit prefix sides brackets margins; }) prefixes}</svg>'';
}
