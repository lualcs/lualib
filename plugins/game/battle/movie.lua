local class = reload("class")
local super = reload("super.basic")

local this = class(super)

function this:ctor()
    super.ctor(self)
end

function this:mainProc(arg)
end

return this
