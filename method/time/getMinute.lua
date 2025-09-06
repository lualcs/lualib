---多少分钟
---@param sec integer|nil @时间
---@return integer @毫秒
return function (sec)
    local sminute = os.date("%M", sec)
    return tonumber(sminute)
end
