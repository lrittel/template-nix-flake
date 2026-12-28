# Template for a general-purpose Nix flake

A small, general-purpose template to quickly create a Nix flake. You choose the
supported systems and whether unfree packages are allowed. The flake always
includes a formatter (`nix fmt`), a formatting check (`nix flake check`) and a
`.gitignore`, and optionally adds:

- a devshell with project-specific packages, enabled automatically via direnv, and
  git hooks (`nixfmt`, `statix`, `deadnix`, and `gitlint` for conventional commits)
- Git LFS support, with the file patterns to track
- an empty package
- an app, which runs the package if there is one
- a GitHub Actions workflow running the checks

The flake description is configurable too.

Usage:

```bash
# Without Nix
copier copy --trust "https://github.com/lrittel/template-nix-flake.git" <destination>

# With Nix
nix run "github:lrittel/template-nix-flake" -- copy --trust <destination>
```
