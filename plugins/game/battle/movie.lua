local class = reload("class")
local super = reload("super.basic")

local this = class(super)

function this:ctor(battle)
    super.ctor(self)
    self:clear(battle)
end

function this:clear(battle)
    self.battle = battle
end

function this:launch(bt)
    assert(false, "not launch")
end

function this:movie()
    local bt = self.battle
end

return this
