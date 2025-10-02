local class = reload("class")
local super = reload("super.basic")
local timer = reload("single.timer")
local randLcg = reload("random.lcg")

local this = class(super)

function this:ctor()
    super.ctor(self)
end

---清理操作数据
function this:clearWork(flgCamp, sort, obj, arg)
    if not obj:isWork() then
        return
    end
    obj:workClear(arg)
end

---检查自动操作
function this:checkWork(flgCamp, sort, obj, arg)
    if not obj:isWork() then
        return
    end
    obj:workProc(arg)
end

---超时自动操作
function this:entrust(arg, round)
    ---本轮超时检查
    if arg.round == round then
        return
    end
    ---阵营自动操作
    arg.bt:for2Camp(self.checkWork, self, arg)
    ---下一步操作
    self:coback(arg)
end

function this:mainProc(arg)
    ---本轮初始化
    arg.bt:for2Camp(self.clearWork, self, arg)
    ---本轮超托管
    local fmt = "battle_move:%d"
    local key = fmt:format(arg.id)
    timer:secFirstBy(key, arg.roundSec, self.entrust, arg, arg.round)
    self:await()
    ---计算出手顺序
    ---执行运算处理
    ---广播本轮结果
end

return this
