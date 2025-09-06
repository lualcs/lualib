local class = reload("class")
local super = reload("super.basic")
---@class vesselUnit:super.basic @单元对象
local this = class(super)

---构造函数
function this:ctor()
    super.ctor(self)
end

---初始函数
---@param pool vessel @自身容器
---@param uuid number @唯一标识
function this:int(pool, uuid)
    self._pool = pool
    self._uuid = uuid
end

---销毁函数
function this:gcback()
    super.gcback(self)
    self._pool:delete(self._uuid)
end

return this
