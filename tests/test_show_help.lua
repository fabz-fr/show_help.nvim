-- https://luaunit.readthedocs.io/en/latest/
local luaunit = require("luaunit")
local show_help = require("lua.show_help.show_help")

-- on définit une "classe" de tests
TestShowHelp = {}

function TestShowHelp:test_get_help()
    local ret 
    show_help.content = ""

    -- When show_help is not configured, returns empty string
    ret = show_help.get_help()
    luaunit.assertEquals(ret, "")

    -- When data is added to show_help, it must return this data
    local content = "This is a test"
    show_help.content = content
    ret = show_help.get_help()
    luaunit.assertEquals(ret, content)
end

function TestShowHelp:test_clear()
    local content = "This is a test"
    show_help.content = content

    -- When show_help is cleared, it shall return an empty string
    show_help.clear()

    ret = show_help.get_help()
    luaunit.assertEquals(ret, "")
end

function TestShowHelp:test_add_custom()
    show_help.content = ""
    local content = "This is a test"
    local second_expected_result = content .. "\n" .. content

    show_help.add_custom(content)

    local ret = show_help.content

    luaunit.assertEquals(ret, content)

    show_help.add_custom(content)

    local ret = show_help.content

    luaunit.assertEquals(ret, second_expected_result)
end

function TestShowHelp:test_add_keymap()
    show_help.content = ""
    local keymap = "<c-r>"
    local content = "This is a test"
    local expected_result = "- " .. keymap .. " : " .. content
    local second_expected_result = expected_result .. "\n" .. expected_result

    show_help.add_keymap(keymap, content)

    local ret = show_help.content

    luaunit.assertEquals(ret, expected_result)

    show_help.add_keymap(keymap, content)

    ret = show_help.content

    luaunit.assertEquals(ret, second_expected_result)
end



-- run the tests
os.exit(luaunit.LuaUnit.run())
