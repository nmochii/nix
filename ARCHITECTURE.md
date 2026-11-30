# How this flake is wired

Read this instead of walking the tree. `README.md` is apply/bootstrap only.

## Layers

```
flake.nix
  mkHome   → standalone home-manager (foreign OS)
  mkSystem → NixOS + optional embedded home-manager
  lib/hm.nix → HM wiring shared by both (special args + module list)

users/options.nix    schema for my.user / my.{editor,shell,vcs}.program (imported by nixos/ and home-manager/)
users/<name>.nix     a module setting those options
nixos/               shared NixOS modules
home-manager/        shared home-manager modules
hosts/<name>/        host deltas only
secrets/             agenix ciphertext
```

`mkSystem` always imports `nixos/` and the user module. If `hosts/<name>/home.nix` exists, it also embeds home-manager with `lib/hm.nix` + that `home.nix`. `mkHome` uses `lib/hm.nix` plus the whole host folder.

## Host files (do not mix the two meanings of `default.nix`)

NixOS (`mkSystem`):

| File | Edit for |
|------|----------|
| `default.nix` | import hardware + `configuration.nix` |
| `configuration.nix` | hostname, boot, `system.stateVersion`, lab-only policy, `my.audio` / `my.network` |
| `hardware-configuration.nix` | generated; never share |
| `home.nix` | `home.stateVersion` + HM deltas (`my.ui` / `my.terminal` if graphical) |

Standalone HM (`mkHome`):

| File | Edit for |
|------|----------|
| `default.nix` | imports `home.nix` (plus anything host-only that isn't a `my.*` option) |
| `home.nix` | `home.stateVersion`, genericLinux (GPU drivers), `my.*` toggles and desktop prefs |

Register every host in `flake.nix`. No auto-discovery. `checks` picks up every registered host automatically.

## Options (`my.*`)

Everything is a typed option; there is no import-time branching. Every area module is always imported and gates itself with `lib.mkIf`.

| Option | Set in | Declared in |
|--------|--------|-------------|
| `my.user.{name,fullName,email,gpgKey,SSoT,bookmarks}` | `users/<name>.nix` | `users/options.nix` |
| `my.keyboard.{layout,variant,options}` | `users/<name>.nix` (HM, GNOME, niri, NixOS xkb) | `users/options.nix` |
| `my.{editor,shell,vcs}.program` | `users/<name>.nix` (host may override) | `users/options.nix` |
| `my.{editor,shell,vcs,tools}.enable`, `my.tools.extras.enable` | host `home.nix` | `home-manager/default.nix` |
| `my.terminal.{enable,program}`, `my.terminal.font.{name,package,size}` | host `home.nix` (font has a default) | `home-manager/default.nix` |
| `my.ui.{enable,interface,wallpaper,cursorTheme,theme}` | host `home.nix` | `home-manager/default.nix` |
| `my.work.olfeo.enable` | host `home.nix` | `home-manager/default.nix` |
| `my.{audio,network}.enable` | host `configuration.nix` | `nixos/default.nix` |

Toggles are off unless the host sets them. `program` options are enums, so a typo fails eval with the allowed values. `terminal.program` and `ui.interface` / `wallpaper` / `cursorTheme` / `theme` have no default: enabling the area without setting them fails eval.

Gating: the area's `default.nix` sets `programs.<x>.enable` behind one `lib.mkIf`:

```nix
config = lib.mkIf (config.my.editor.enable && config.my.editor.program == "hx") {
  programs.helix.enable = true;
};
```

Sibling files that only set `programs.<x>.*` (settings, keybindings, languages, themes) need no gate: home-manager ignores them while the program is disabled. Gate a file only when it sets something that applies on its own: `home.packages`, `home.shellAliases`, `home.file` / `xdg.configFile`, `dconf.settings`, `programs.fish.shellAbbrs`, or another program's `enable`.

Exception: niri-flake evaluates `programs.niri.settings` even when niri is off, so every file under `ui/niri/` stays gated.

Settings that depend on another program follow that program, not the `my.*` choice behind it: `lib.mkIf config.programs.<other>.enable`. Example: fzf keeps Ctrl-R unless `programs.atuin.enable`; jj helpers gate on `programs.jujutsu.enable`; jjui's difft previews on `programs.difftastic.enable`.

When dropping a gate, check the off state: `nix eval` the host `drvPath` before and after; it must not change.

`home-manager/ui/gnome/` applies whenever `my.ui.enable` (its dconf/GTK settings are used under niri too); `ui/niri/` also requires `interface == "niri"`.

`gpgKey = null` (the default) disables git/jj signing.

## Special args (modules must list them)

Available in NixOS modules: `inputs`.

Available in HM modules: `inputs`, `system` (from `extraSpecialArgs`, so also usable in `imports`).

User and UI settings come from `config.my.*`, not special args. `...` does not bind special args; list the ones you use.

## age vs agenix

- `agenix` = flake input and Nix modules (`nixos/agenix.nix`, `inputs.agenix.*`)
- `age` = CLI, option namespace (`age.secrets`, `age.identityPaths`), and `home-manager/tools/age.nix`
- ciphertext lives in `secrets/` as `*.age`

NixOS and HM each need their own `age.identityPaths`. Do not merge those files.

## What to edit

| Change | Files |
|--------|--------|
| New NixOS host | `hosts/<name>/` (NixOS table above) + `flake.nix` `nixosConfigurations` |
| New standalone HM host | `hosts/<name>/` (HM table) + `flake.nix` `homeConfigurations."user@host"` |
| New user | `users/<name>.nix` (schema in `users/options.nix`) + pass it in `flake.nix` |
| Locale, timezone, user account, unfree, system shell | `nixos/common.nix` |
| Lab VM passwords, autologin, open SSH, firewall off | `hosts/virtual-mochi/configuration.nix` only |
| PipeWire / NetworkManager behavior | `nixos/audio/`, `nixos/network/` |
| New NixOS service area | `nixos/<area>/` + `my.<area>.enable` in `nixos/default.nix` + enable on the host |
| Shared CLI / editor / shell / vcs | `home-manager/<area>/` (`lib.mkIf config.my.<area>.enable`) |
| New HM area | `my.<area>` option + import in `home-manager/default.nix`; enable in a host `home.nix` |
| New editor / shell / vcs / terminal / interface | add to the enum, add the module gated on `program == "<name>"`, import it from the area `default.nix` |
| CLI tool / app | one-liners (enable / package / alias) inline in the area `default.nix` (or `tools/extras.nix`); own file only when it has real config |
| Extra CLI tools | `home-manager/tools/extras.nix`; `my.tools.extras.enable` on the host |
| Desktop (niri / gnome / terminal) | `home-manager/ui/`, `home-manager/terminal/`; `my.ui` / `my.terminal` in host `home.nix` |
| Work overlay | `home-manager/extras/olfeo/`, every file gated on `my.work.olfeo.enable` (set in host `home.nix`) |
| Secret | `secrets/*.age` + `age.secrets` in the module that consumes it |
| Flake builders (`mkHome`, `mkSystem`, shared HM wiring, check matrix) | `lib/` |
| Flake input | `flake.nix`; pin niri / DMS / clin-style inputs to a commit |
| nixpkgs or home-manager | both together: `nix flake update nixpkgs home-manager` |
| Did I break eval? | `./check.sh` (`nix fmt -- --ci` (nixfmt, shfmt, taplo) + `nix flake check --no-build` + lint: deadnix, statix) |
| Format | `nix fmt` |

## Current hosts

- `virtual-mochi` — NixOS VM. No audio/network/UI modules. Lab passwords stay here.
- `agent-mochi` — standalone HM desktop (GNOME + Ghostty + genericLinux GPU drivers + olfeo).

A NixOS desktop enables `my.network` / `my.audio` (and later session) in `configuration.nix`, plus HM `my.ui` / `my.terminal` in `home.nix`.
