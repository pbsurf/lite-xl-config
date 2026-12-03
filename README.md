# lite-xl-config

The user directory of a machine where [our fork of Lite XL](https://github.com/pbsurf/lite-xl)
is developed, run from the lite-xl checkout beside it (`../lite-xl/scripts/run.sh`, which
runs our add-ons from the checkout): its `init.lua` loads the fork's setup for C/C++ and
Python development, which lives in lite-xl itself (`data/configs/dev/init.lua`), then this
machine's `local.lua` (not in the repository).

To use that setup elsewhere, nothing here is needed: get lite-xl (the nightly packages:
https://github.com/pbsurf/lite-xl/releases/tag/nightly), and at its first start choose
"Set up for development".
