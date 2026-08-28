# scripts/

Backups of custom scripts used to customize this Omarchy setup (window
manager toggles, helper commands, etc.) that need to live on `PATH` at
`~/.local/bin/` but should also be version-controlled with the rest of
this dotfiles repo.

## Convention

For any custom script that needs to live in `~/.local/bin/`:

1. Put the real file here in `~/.config/scripts/<name>`.
2. Symlink it into place:
   ```bash
   ln -sf ~/.config/scripts/<name> ~/.local/bin/<name>
   ```
3. Never keep two independent copies — `~/.config/scripts/` is the
   single source of truth, `~/.local/bin/` just holds the symlink.

This keeps one copy of each script, tracked in git here, while still
being executable from anywhere on `PATH`.
