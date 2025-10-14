
local current_dir = debug.getinfo(1, "S").source:match("@?(.*/)")
package.path = package.path .. ";" .. current_dir .. "../../libs/lua_utils/lua/?.lua;"
                              .. current_dir .. "../../libs/lua_utils/lua/?/init.lua"

local tables = require("lua_utils.tables")
local common = require("show_help.common")

local M = {}

M.default_opts = {
    show_help_keymap = '?',
    win_width = 0.7,
    win_height = 0.7,
    keymap_header_text = "- ",
    keymap_middle_text = " : ",
    keymap_desc = "Keymap to show help window",
    trigger = common.Triggered.in_buffer,
    trigger_keymap = '<F1>',
    trigger_mode = common.TriggerMode.normal,
    help_header = "Help:",
}

function M.setup(opts)
    M.opts = tables.merge_settings(M.default_opts, opts)
	M.sh = require('show_help.show_help').setup(M.opts)
    return M

end

function M.load(cfg)
    if not M.sh then
        vim.api.nvim_err_writeln("Error: uninitialized value, setup() is required.")
    end

    M.sh.configure(cfg)
end


return M
