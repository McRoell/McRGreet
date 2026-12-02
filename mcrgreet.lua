local _, ns = ...

-- Handlers for the /mcrgreet subcommands
local handlers = {
    hi    = function() ns.MCRHI() end,
    bye    = function() ns.MCRBYE() end,
    config   = function() ns.MCRGREETCONFIG() end,
}

SLASH_SAYHI1 = "/sayhi"
	SlashCmdList["SAYHI"] = ns.MCRHI;

SLASH_SAYBYE1 = "/saybye"
	SlashCmdList["SAYBYE"] = ns.MCRBYE;

SLASH_MCRGREET1 = "/mcrgreet"
SlashCmdList["MCRGREET"] = function(msg)
    msg = strtrim(msg or "")
    local cmd, rest = msg:match("^(%S*)%s*(.*)$")
    cmd = cmd:lower()

    local handler = handlers[cmd]
    if handler then
        handler(rest)
    else
        print("Usage: /mcrgreet <hi|bye|config>")
    end
end
