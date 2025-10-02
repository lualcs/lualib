local file = "global.objects.lua"
local newc = require("newc")
local wmap = reload("wmap")
return newc(file, "objecs", wmap)
