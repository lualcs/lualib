local getZero = reload("time.getZero")

---间隔天
---@param aSec 	number	@日期表
---@param bSec 	number	@日期表
---@return integer
return function (aSec, bSec)
    aSec = getZero(aSec)
    bSec = getZero(bSec)
    return math.abs(aSec - bSec) // 86400
end
