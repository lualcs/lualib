local cjson = require("cjson")
local function localf(str)
    local func = load("return " .. str)
    if not func then
        return cjson.decode(str)
    end
    return func()
end

return localf
