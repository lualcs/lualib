local class = reload("class")
local super = reload("ability.super")

---@class healBlood:abilitySuper @治疗-血量
local this = class(super)

function this:ctor()
    super.ctor(self)
end

function this:launch()
    super.launch(self)
end

return this
