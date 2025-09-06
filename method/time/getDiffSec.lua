---间隔秒
---@param date 	table	@日期表
---@return number
return function (date)
    return ((date.day or 0) * 86400) + ((date.hour or 0) * 3600) + ((date.min or 0) * 60) + (date.sec or 0)
end
