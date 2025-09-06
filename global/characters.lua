---游戏单例对象
local file = "global.characters.lua"
local newc = require("newc")
local wmap = reload("wmap")
return newc(file, "objecs", wmap)
