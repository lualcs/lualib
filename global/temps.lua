local file = "global.temps.lua"
local newc = require("newc")
---保证在使用过程中不会再次使用
return newc(file, "temps")
