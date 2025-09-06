---多少秒
---@param sec integer|nil @时间
---@return integer @毫秒
return function (sec)
    local ssec = os.date("%S", sec)
    return tonumber(ssec)
end
