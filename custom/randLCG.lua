local class = reload("class")
local super = reload("super.basic")
local ifUInt = reload("ifNumber")

-- LCG算法参数 (使用MINSTD标准参数)
local a = 48271      -- 乘数
local m = 2147483647 -- 模数 (2^31-1)
local c = 0          -- 增量

---@class randLCG : super.basic @LCG-随机算法
local this = class(super)

function this:ctor(seed)
    super.ctor(self)
    -- 种子有效性验证
    if not ifUInt(seed) then
        error("seed not uint")
    end

    if seed >= m then
        error("seed not 0~2147483646")
    end
    self._star = seed ---初始种子
    self._nums = 0    ---随机次数
    self._seed = seed
end

---生成随机数
---@param min? number 可选下限值
---@param max? number 可选上限值
---@return number
function this:rand(min, max)
    -- 更新种子 (LCG核心算法)
    self._seed = (a * self._seed + c) % m
    self._nums = self._nums + 1
    local value = self._seed

    -- 参数类型处理
    if not min and not max then -- 无参数：返回[0,1)浮点数
        return value / (m - 1)
    elseif min and not max then -- 单参数：返回[1, min]整数
        local n = math.floor(min)
        if n < 1 then
            error("参数必须≥1")
        end
        return 1 + (value % n)
    else
        -- 双参数：返回[min, max]整数
        local low = math.floor(min)
        local high = math.floor(max)
        if low > high then
            low, high = high, low
        end

        local range = high - low + 1
        if range < 1 then
            error("无效数值范围")
        end
        return low + (value % range)
    end
end

return this
