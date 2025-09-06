local super = reload("timer")
local class = reload("class")

---@class clock:timer @时钟器
local this = class(super)

---构造
---@param fmt string @格式字符
function this:ctor(fmt)
    super.ctor(self)
    self._fmt = fmt
end

---修改
function this:alter(fmt)
    self._fmt = fmt
end

---检测器
---@param inow number @当前时间
---@param iend number @结束时间
function this:ifExpire(inow, iend)
    return super.ifExpire(self, inow, iend)
end

return this
