---几点钟
---@param sec integer|nil @时间
---@return integer @毫秒
return function (sec)
    local shour = os.date("%H", sec)
    return tonumber(shour)
end
