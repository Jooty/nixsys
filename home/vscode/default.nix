{ config, pkgs, lib, ... }: let
  EXTENSION_IDS = import ./extensions.nix;
  resolve = id: lib.attrByPath (lib.splitString "." id) null pkgs.vscode-extensions;
  packaged = lib.filter (extension: extension != null) (map resolve EXTENSION_IDS);
in {
  programs.vscode = {
    enable = !config.nixsys.laptop;
    package = pkgs.vscode;
    profiles.default = {
      extensions = packaged;
      userSettings = {
        "workbench.startupEditor" = "none";
        "workbench.iconTheme" = "vscode-icon-theme";
        "workbench.colorTheme" = "Kanagawa";
        "editor.cursorStyle" = "block";
        "editor.fontFamily" = "Fira Code";
        "editor.fontLigatures" = true;
        "editor.fontSize" = 12;
        "editor.largeFileOptimizations" = false;
        "debug.onTaskErrors" = "showErrors";
        "debug.console.fontSize" = 11.5;
        "terminal.integrated.fontSize" = 11.5;
        "terminal.integrated.defaultProfile.linux" = "fish";
        "terminal.integrated.enableMultiLinePasteWarning" = "never";
        "explorer.confirmDragAndDrop" = false;
        "explorer.confirmDelete" = false;
        "files.exclude" = {
          "**/__pycache__" = true;
          "**/.idea" = true;
          "**/bin" = true;
          "**/obj" = true;
        };
        "git.ignoreMissingGitWarning" = true;
        "git.openRepositoryInParentFolders" = "never";
        "git.enableSmartCommit" = true;
        "dotnet.codeLens.enableTestsCodeLens" = false;
        "dotnet.codeLens.enableReferencesCodeLens" = false;
        "python.analysis.typeCheckingMode" = "standard";
        "security.workspace.trust.untrustedFiles" = "open";
        "extensions.ignoreRecommendations" = true;
        "markdown-preview-enhanced.previewTheme" = "monokai.css";
        "dart.openDevTools" = "flutter";
        "[dart]" = {
          "editor.formatOnSave" = true;
          "editor.formatOnType" = true;
          "editor.rulers" = [ 80 ];
          "editor.selectionHighlight" = false;
          "editor.tabCompletion" = "onlySnippets";
          "editor.wordBasedSuggestions" = "off";
        };
      };
    };
  };
}
