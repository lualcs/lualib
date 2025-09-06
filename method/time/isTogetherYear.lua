---是否同年
---@param aTime number @时间
---@param bTime number @时间
---@return boolean
return function (aTime, bTime)
    local as = os.date("%Y", aTime)
    local bs = os.date("%Y", bTime)
    return as == bs
end
