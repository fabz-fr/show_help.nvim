local common = require("show_help.common")

local M = {
    content = {},
}

--- Create the buffer that is used in show_help window
function M.create_buffer()
    M.file_buffer = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_buf_set_lines( M.file_buffer, 0, -1, false, {})
    vim.api.nvim_buf_set_option(M.file_buffer, "bufhidden", "hide")
    vim.api.nvim_buf_set_option(M.file_buffer, "filetype", "show_help")
    vim.api.nvim_buf_set_option(M.file_buffer, "modifiable", false)
    vim.api.nvim_buf_set_option(M.file_buffer, "readonly", true)
end

--- Create the window to show the help
function M.create_win()
    if M.file_buffer == nil then
        vim.api.nvim_err_writeln("Error: uninitialized buffer, initialize m_buffer")
    end

    local total_width             = math.floor(vim.o.columns * M.opts.win_width)
    local total_height            = math.floor((vim.o.lines ) * M.opts.win_height)
    local row                     = math.floor((vim.o.lines  - total_height) / 2)
    local col                     = math.floor((vim.o.columns - total_width) / 2)
    local left_width              = math.floor(total_width)
    local right_width             = total_width - left_width - 1

    M.file_window = vim.api.nvim_open_win(M.file_buffer, true, {
        relative = "editor",
        width = left_width,
        height = total_height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
        title = "show_help",
        title_pos = "center",
    })

    -- 🟢 Ajout du keymap local à cette fenêtre
    vim.keymap.set("n", "q", function()
        vim.api.nvim_win_close(M.file_window, true)
    end, { buffer = M.file_buffer, nowait = true, silent = true })
end

--- Return the content of help.
--- @return string containing what help is suppose to show.
function M.get_help()
    return M.content
end

--- Clear the content of show_help
function M.clear()
    M.content = {}
end

--- Add content to show_help
--- @param str string value to append to the content of show_help
function M.add_custom(str)
    table.insert(M.content, str)
end

--- Add a keymap value
--- @param str keymap value
--- @param str keymap description of the keymap
function M.add_keymap(keymap, desc)
        table.insert(M.content, M.opts.keymap_header_text .. keymap .. M.opts.keymap_middle_text .. desc
)
end

function M.fill_buffer()
    if #M.content == 0 then
        vim.api.nvim_err_writeln("Error: uninitialized M.content, content sould be added")
        return
    end

    local t2 = {}
    for _,it in ipairs(M.content) do

        table.insert(t2, M.opts.keymap_header_text .. it.keymap .. "mode " .. "<" .. it.keymap .. ">" .. M.opts.keymap_middle_text .. it.desc)

    end

    vim.api.nvim_buf_set_option(M.file_buffer, "modifiable", true)
    vim.api.nvim_buf_set_option(M.file_buffer, "readonly", false)
    vim.api.nvim_buf_set_lines(0, 0, -1, false, t2)
    vim.api.nvim_buf_set_option(M.file_buffer, "modifiable", false)
    vim.api.nvim_buf_set_option(M.file_buffer, "readonly", true)
end

function M.show()
    M.create_buffer()
    M.create_win()

    M.fill_buffer()
end

function M.setup(opts)
    M.opts = opts
    return M
end

--- start the show_help. It doesn't start when loaded but when keymap is written by user
--- @param cfg: It can either be a string, containing the help or an array, if an array is used
--- it must contain a table of keymaps and data
function M.configure(cfg)
    if cfg then
        if type(cfg) == "table" then
            for _,it in pairs(cfg) do
                M.add_custom(it)
            end
        else
            M.add_custom(cfg)
        end
    end

    local mode = M.opts.trigger_mode == common.TriggerMode.normal and 'n' or 'v'

    vim.keymap.set(mode, M.opts.trigger_keymap, "<NOP>", { noremap = true, silent = true })
    vim.keymap.set(mode, M.opts.trigger_keymap, M.show, { desc = M.opts.keymap_desc })
end

return M
