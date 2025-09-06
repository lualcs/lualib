local file = "global.midws.lua"
local newc = require("newc")
return newc(file, "midws")

--[[单例中间件
    lpb     = 全局protobuffer   协议库封装
    rdb     = 全局redis         客户端封装
    xdb     = 全局redis         客户端封装
    mdb     - 全局mysql         客户端封装
    cdb     - 全局clickhouse    客户端封装
    gdb     - 全局mongodb       客户端封装
    email   - 全局邮件处理
]]
