set -gx LUAROCKS_CONFIG $XDG_CONFIG_HOME/luarocks/config.lua

# versioned variables, so LuaJIT (nvim, mpv) doesn't pick up 5.5 modules
set -l tree $XDG_DATA_HOME/luarocks
set -gx LUA_PATH_5_5 "$tree/share/lua/5.5/?.lua;$tree/share/lua/5.5/?/init.lua;;"
set -gx LUA_CPATH_5_5 "$tree/lib/lua/5.5/?.so;;"

fish_add_path -g $tree/bin
