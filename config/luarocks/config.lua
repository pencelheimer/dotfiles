local data_home = os_getenv("XDG_DATA_HOME") or (home .. "/.local/share")

-- keep rocks out of ~/.luarocks
home_tree = data_home .. "/luarocks"
rocks_trees = {
   { name = "user", root = home_tree },
   { name = "system", root = "/usr" },
}

-- install to the user tree without --local
local_by_default = true
