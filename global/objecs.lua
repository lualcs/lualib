local file = "global.objects.lua"
local newc = require("newc")
local weak = reload("weak")
return newc(file, "objecs", weak)
