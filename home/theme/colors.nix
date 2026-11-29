{ inputs }:
(builtins.fromTOML (builtins.readFile "${inputs.gestalt}/theme/tokens.toml")).color
