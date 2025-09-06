---多少号
---@param sec integer|nil @时间
---@return integer @几号
return function (sec)
    return tonumber(os.date("%d", sec))
end
