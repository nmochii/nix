# Nix

Personal NixOS and home-manager configurations.

## Two deployment modes

### Standalone home-manager (`mkHome`)

For non-NixOS hosts. Manages user environment only. System services (NetworkManager, PipeWire, greetd, …) stay on the host OS.

```nix
homeConfigurations."user@hostname" = mkHome {
  hostModule = ./hosts/hostname;
  system = "x86_64-linux";
  user = ./users/user.nix;
};
```

Apply with:

```sh
home-manager switch --flake .
```

### Full NixOS system (`mkSystem`)

Manages the system and home-manager: users, locale, agenix, and optional NixOS modules (`my.network`, `my.audio`, …). A graphical host enables those from `configuration.nix` and the home-manager UI stack from `home.nix`.

```nix
nixosConfigurations.hostname = mkSystem {
  hostModule = ./hosts/hostname;
  system = "x86_64-linux";
  user = ./users/user.nix;
};
```

Apply with:

```sh
sudo nixos-rebuild switch --flake .
```

## Adding a new host

Register the host in `flake.nix` under `homeConfigurations` or `nixosConfigurations`. Shared pieces live in `nixos/` and `home-manager/`; the host folder should only hold deltas.

### NixOS host (`mkSystem`)

Create `hosts/<hostname>/` with:

- `default.nix` — imports `./hardware-configuration.nix` and `./configuration.nix`
- `configuration.nix` — hostname, boot, `system.stateVersion`, lab-only policy, and NixOS module toggles (`my.network.enable`, `my.audio.enable`)
- `hardware-configuration.nix` — generated, never shared
- `home.nix` — `home.stateVersion` and host-specific home-manager (`my.editor` / `shell` / `tools` / `vcs` enables; `my.ui` / `my.terminal` only on graphical hosts; `my.tools.extras.enable` for extra CLI tools)

### Standalone home-manager host (`mkHome`)

Create `hosts/<hostname>/` with:

- `default.nix` — imports `home.nix`
- `home.nix` — `home.stateVersion`, `my.*` toggles (incl. `my.work.olfeo.enable`) and desktop prefs (`my.ui.interface`, `my.terminal.program`, wallpaper, …), genericLinux (incl. `gpu.enable` for host GPU drivers), and other foreign-distro bits

Then:

1. Create a user module in `users/` if needed (schema: `users/options.nix`)
2. Register the host in `flake.nix`
3. Update nixpkgs and home-manager together, then apply

## Updating

Always bump nixpkgs and home-manager together so HM modules match nixpkgs:

```sh
nix flake update nixpkgs home-manager
```

Format check and eval every host:

```sh
./check.sh
```

`nix fmt` formats; `nix flake check` (without `--no-build`) also builds every host.
