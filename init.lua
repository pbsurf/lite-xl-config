-- The user module of a machine that runs lite-xl from its checkout beside this directory
-- (scripts/run.sh, run.bat): lite-xl's setup for C/C++ and Python development,
-- data/configs/dev/init.lua, with our add-ons from the build's data/addons, which links
-- to the checkout's (edits there take effect on restart); then this machine's settings.

local core = require "core"

-- reload_module, so that it runs again with this file (on saving it, and on changing
-- project)
core.reload_module("configs.dev")

-- Settings for this machine only (font paths, scale, git or clangd at another
-- location), in local.lua beside this file: not in the repo. Last, so it can
-- override anything above; dofile, so it runs again with this file.
local local_init = USERDIR .. PATHSEP .. "local.lua"
if system.get_file_info(local_init) then dofile(local_init) end
