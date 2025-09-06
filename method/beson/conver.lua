local newt = reload("newt")
local delt = reload("delt")
local ifTable = reload("ifTable")
local ifString = reload("ifString")

local function localf(beson)
    if not ifTable(beson) then
        return beson
    end
    local keys = newt()
    for k, v in pairs(beson) do
        if ifTable(v) then
            localf(v)
        elseif v == "true" then
            beson[k] = true
        elseif v == "false" then
            beson[k] = false
        end
        if ifString(k) then
            table.insert(keys, k)
        end
    end

    ---将可以转换为数字的字符串键转换为数字
    for _, k in ipairs(keys) do
        local num = tonumber(k)
        if num then 
            local v = beson[k]
            beson[k] = nil
            beson[num] = v
        end
    end
    delt(keys)
    return beson
end

return localf
