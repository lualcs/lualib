---是否同日
---@param aTime number @时间
---@param bTime number @时间
---@return boolean
return function (aTime, bTime)
    local as = os.date("%Y%m%d%H%M", aTime)
    local bs = os.date("%Y%m%d%H%M", bTime)
    return as == bs
end
