{user, ...}:
if builtins.hasAttr "editor" user
then
  assert builtins.elem user.editor ["hx" "goed"]; {
    imports = [
      ./extras.nix
      ./${user.editor}
    ];
  }
else {}
