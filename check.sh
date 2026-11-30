#!/usr/bin/env bash
set -euo pipefail
nix fmt -- --ci
nix flake check --no-build
# --no-build skips derivation checks; lint is cheap, so build that one.
nix build --no-link .#checks.x86_64-linux.lint
