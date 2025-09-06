local clear = require("table.opt.clear")
---空表
local t = {}
return function ()
    return clear(t)
end
