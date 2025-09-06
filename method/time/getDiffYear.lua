---间隔多少年
---@param aSec 	number	@日期表
---@param bSec 	number	@日期表
---@return integer
return function (aSec, bSec)
    local aYear = os.date("%Y", aSec)
    local bYear = os.date("%Y", bSec)
    return math.abs(aYear - bYear)
end
