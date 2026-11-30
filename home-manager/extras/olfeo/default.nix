# Gated per file on my.work.olfeo.enable.
{
  imports = [
    ../../tools/cursor.nix # __describe_mr for the MR scripts
    ./bookmarks.nix
    ./cloud.nix
    ./database.nix
    ./vcs.nix
    ./ssh.nix
    ./tools.nix
  ];
}
