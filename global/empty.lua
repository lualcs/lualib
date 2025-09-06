local file = "global.codile.lua"
local newc = require("newc")
---一个全局空表
local meta = newc(file, "meta")
meta.__newindex = function ()
    error("attempt to modify a read-only table")
end

local empty = newc(file, "meta")
return setmetatable(empty, meta)
