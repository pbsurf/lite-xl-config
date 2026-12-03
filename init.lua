-- The user module of a machine with the lite-xl checkout beside this directory
-- (development): lite-xl's setup for C/C++ and Python development,
-- data/configs/dev/init.lua in the checkout, with our add-ons from the checkout; then
-- this machine's settings.

local core = require "core"

-- ours from the checkout (edits there take effect on restart), opt-in as a package's
-- data/addons is, and before it, so they win; their native modules (libterminal,
-- hunspell) from a build: LITE_BUILD's, else the one the editor runs from in place.
-- First: the setup below loads its theme from there.
core.add_addon_dir(USERDIR .. PATHSEP .. ".." .. PATHSEP .. "lite-xl" .. PATHSEP .. "addons", { opt_in = true })
core.add_addon_dir((os.getenv("LITE_BUILD") or EXEDIR) .. PATHSEP .. "addons")

-- reload_module, so that it runs again with this file (on saving it, and on changing
-- project)
core.reload_module("configs.dev")

-- Settings for this machine only (font paths, scale, git or clangd at another
-- location), in local.lua beside this file: not in the repo. Last, so it can
-- override anything above; dofile, so it runs again with this file.
local local_init = USERDIR .. PATHSEP .. "local.lua"
if system.get_file_info(local_init) then dofile(local_init) end
