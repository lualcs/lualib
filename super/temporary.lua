local class = reload("class")
local super = reload("super.basic")
local loginfo = reload("single.loginfo")

---@class Temporary : super.basic @临时阶段功能基类
local this = class(super)

function this:ctor(info)
    super.ctor(self)
    self._info = info
    self:launch()
end

function this:stateRun()
    loginfo("Temporary stateRun")
end

---结算阶段
function this:stateCalc()
    loginfo("Temporary stateCalc")
end

---展示阶段
function this:stateView()
    loginfo("Temporary stateView")
end

---删除阶段
function this:stateDele()
    loginfo("Temporary stateDele")
end

---重置处理
function this:resetProc()
    loginfo("Temporary resetProc")
end

return this
