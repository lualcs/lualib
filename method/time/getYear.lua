---多少年
---@param sec integer|nil @时间
---@return integer @毫秒
return function (sec)
    local syear = os.date("%Y", sec)
    return tonumber(syear)
end
