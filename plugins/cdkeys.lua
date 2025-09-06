local newc = require("newc")
local file = "plugins.cdkeys.lua"
local tags = "cdkeys"
---角色信息{[cdkey] = pbCharacter}
---@type table<number,table>
return newc(file, tags)
