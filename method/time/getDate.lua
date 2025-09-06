---获取日期
---@param sec integer|nil @时间
---@return table @日期
return function (sec)
    return other.tabdate("*t", sec or os.time())
end
