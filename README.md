# lite-xl-config

A user directory for [our fork of Lite XL](https://github.com/pbsurf/lite-xl): settings
(`init.lua`) and the add-ons they use (`config.addons`).

## Setting it up

1. Get lite-xl: the package for your platform (`lite-xl-windows-x64.zip`,
   `lite-xl-linux-x86_64.tar.gz`) from the fork's releases (the nightly one follows
   master). It has all of our add-ons in `data/addons`, none of them on by default.
2. Put this repository where lite-xl looks for its user directory:
   - beside the executable, as `user` (a portable folder):
     `git clone https://github.com/pbsurf/lite-xl-config lite-xl/user` (or unzip it there);
   - or `~/.config/lite-xl` (Linux), `%USERPROFILE%\.config\lite-xl` (Windows);
   - or anywhere, with `lite-xl --userdir DIR`.
3. Start lite-xl. Ours listed in `config.addons` are on at once; the upstream ones it
   lists (and those ours need) aren't there yet: the plugin manager asks to install them,
   then to restart. Until then, a few plugins that need them log errors.

The plugin manager (`plugin-manager:show`) lists every add-on, ours and upstream's, to turn
on and off or install; a change made there is this machine's (kept in `storage/`), while
`config.addons` is what goes with the config.

Settings for one machine only (font paths, scale, git or clangd elsewhere) go in
`local.lua` beside `init.lua`, which isn't in the repository.

## Not add-ons

- **Spell check dictionary:** the spellcheck plugin offers to download en_US into
  `dictionaries/` the first time it finds none (Linux: the system's `/usr/share/hunspell`
  is used when there).
- **clangd** (C and C++ in the lsp plugin): not installed by anything here. `init.lua`
  uses `LITE_CLANGD` if set, else `tools/clangd/bin/clangd[.exe]` here, else `clangd` on
  PATH; without one, C and C++ files get no lsp. On Windows, unzip a release from
  https://github.com/clangd/clangd/releases (e.g. `clangd-windows-20.1.8.zip`) and
  rename its folder to `tools/clangd`, or install LLVM; on Linux, the distribution's
  `clangd` package.

## Development

With the lite-xl checkout beside this directory (`../lite-xl`), `init.lua` adds its
`addons/` (and a build's native modules: `LITE_BUILD`, else the running executable's
directory), so ours come from the checkout: edits there take effect on restart.

Before `config.addons`, `addons.sh` installed ours into `plugins/` here as symlinks
(`lpm install --symlink`). Plugins in the user directory come first and aren't opt-in,
so remove those symlinks where they're left (`find plugins libraries -type l -delete`).
