# Template for a general-purpose Nix flake

A small, general-purpose template to quickly create a Nix flake. It currently
provides a devshell for installing project-specific packages.

Usage:

```bash
# Without Nix
copier copy --trust "https://github.com/lrittel/template-nix-flake.git" <destination>

# With Nix
nix run "github:lrittel/template-nix-flake" -- copy --trust <destination>
```
