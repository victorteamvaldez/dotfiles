# TODO

Deferred work for this dotfiles repo.

## Version-control app configs that live under `~/.config/<app>/...`

**Status:** deferred (not urgent).

**Problem.** The symlink mechanism in `script/bootstrap` (`link_file` + the
`*.symlink` discovery) only links a repo file `NAME.symlink` to `~/.NAME` at the
top level of `$HOME`. It cannot place a file into a nested path such as
`~/.config/<app>/...`. So configs that live in nested locations are currently
*not* version-controlled by this repo.

**Affected apps.**
- **Rex** — config at `~/.config/rex/init.lua`.
- **Ghostty** — config at a nested path too (`~/.config/ghostty/config`, or on
  macOS `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty`).

Both currently have install-only topics (`rex/`, `ghosty/`); neither syncs its
config.

**Options when we pick this up.**
1. Per-topic custom link step — keep the real config in the topic dir (e.g.
   `rex/init.lua`) and link it explicitly, e.g.:
   ```sh
   mkdir -p ~/.config/rex
   ln -sf "$PWD/init.lua" ~/.config/rex/init.lua
   ```
   Simple, but a one-off deviation from the generic `*.symlink` system.
2. Extend `bootstrap`'s `link_file` to support nested targets (e.g. a
   `*.symlink` naming convention that encodes a `~/.config/...` destination).
   More general, more invasive.

**Note.** Low urgency for Rex right now: `~/.config/rex/init.lua` currently holds
no real bindings (the migrated Ghostty config was empty), so there is little to
sync until Rex is actually customized.
