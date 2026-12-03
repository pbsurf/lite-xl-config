# lite-xl-config

The user directory of a machine where [our fork of Lite XL](https://github.com/pbsurf/lite-xl)
is developed: its `init.lua` uses the add-ons from the lite-xl checkout beside it
(`../lite-xl`) and loads the fork's recommended setup, which lives in lite-xl itself
(`data/configs/default/init.lua`), then this machine's `local.lua` (not in the repository).

To use that setup elsewhere, nothing here is needed: get lite-xl (the nightly packages:
https://github.com/pbsurf/lite-xl/releases/tag/nightly) and, in its user module, uncomment
`core.reload_module("configs.default")`. lite-xl's README says what it needs besides
(the spellcheck dictionary, clangd).

Before `config.addons`, `addons.sh` installed our add-ons into `plugins/` here as symlinks
(`lpm install --symlink`). Plugins in the user directory come first and aren't opt-in, so
remove those symlinks where they're left (`find plugins libraries -type l -delete`).
