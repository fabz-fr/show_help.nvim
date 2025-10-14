local M = {}


local current_dir = debug.getinfo(1, "S").source:match("@?(.*/)")
package.path = package.path .. ";" .. current_dir .. "../../libs/lua_utils/lua/?.lua;"
    .. current_dir .. "../../libs/lua_utils/lua/?/init.lua"
enum = require("lua_utils.enum")

--- globals means that show_help can be generated everywhere in neovim
--- in_buffer means that show_help can be generated only in the buffer it was generated in
M.Triggered = enum.enum({ "global", "in_buffer" })

-- Mode of trigger of show_help
M.TriggerMode = enum.enum({ "normal", "insert" })


return M
