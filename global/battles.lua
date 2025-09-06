---游戏单例对象
local file = "global.battles.lua"
local newc = require("newc")
local wmap = reload("wmap")
return newc(file, "battles", wmap)
