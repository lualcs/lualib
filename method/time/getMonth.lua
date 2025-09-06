---多少月
---@param sec integer|nil @时间
---@return integer @月份
return function (sec)
    local smonth = os.date("%m", sec)
    return tonumber(smonth)
end
