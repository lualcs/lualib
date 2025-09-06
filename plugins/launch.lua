local class = reload("class")
local super = reload("super.basic")

---@class launch : super.basic @启动管理
local this = class(super)

function this:ctor()
    self:async(self.launch, {})
end

return this
