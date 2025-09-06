local file = "global.single.lua"
local newc = require("newc")
return newc(file, "single")

--[[单例中间件
    timer    = 全局定时器
    spdlog   = 全局日志
    fcook    = 全局自增
    reusable = 全局回收
]]
