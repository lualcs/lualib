local class = reload("class")
local super = reload("super.basic")

---@class bagManager @背包管理
local this = class(super)

function this:ctor()
    super.ctor(self)
    self:clear()
end

function this:clear()
end

return this
