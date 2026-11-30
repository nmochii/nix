# Schema for users/<name>.nix. Imported by both nixos/ and home-manager/.
{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  options.my = {
    user = {
      name = mkOption { type = types.str; };
      fullName = mkOption { type = types.str; };
      email = mkOption { type = types.str; };
      gpgKey = mkOption {
        type = types.nullOr types.str;
        default = null;
      };
      flake = mkOption {
        type = types.str;
        description = "Where this repo is checked out; nh's hms / up / os use it from any directory.";
      };
      SSoT = mkOption {
        type = types.str;
        description = "Directory holding secrets, keys and notes kept outside the store.";
      };
      bookmarks.firefox = mkOption {
        type = types.listOf types.anything;
        default = [ ];
      };
    };

    keyboard = {
      layout = mkOption {
        type = types.str;
        default = "us";
      };
      variant = mkOption {
        type = types.str;
        default = "";
      };
      options = mkOption {
        type = types.listOf types.str;
        default = [ ];
      };
    };

    editor.program = mkOption {
      type = types.enum [
        "hx"
        "goed"
      ];
      default = "hx";
    };
    shell.program = mkOption {
      type = types.enum [
        "fish"
        "nu"
        "bash"
      ];
      default = "bash";
    };
    vcs.program = mkOption {
      type = types.enum [
        "jj"
        "git"
      ];
      default = "git";
    };
  };
}
