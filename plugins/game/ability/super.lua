local class = reload("class")
local super = reload("super.basic")

---@class abilitySuper @技能基类
local this = class(super)

function this:ctor()
    super.ctor(self)
end

function this:launch()
    super.launch(self)
end

return this
