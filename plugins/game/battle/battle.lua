local class = reload("class")
local randomLcg = reload("random.lcg")
local super = reload("super.basic")
local movie = reload("battle.movie")
local timer = reload("single.timer")
local battles = reload("global.battles")
---@class cross_battle
local this = class(super)

---对象释放
function this:gcback()
    local arg = self.arg
    arg.battle = nil
    battles.map[arg.id] = nil
end

---创建战斗数据
function this:create(arg)
    arg.acamp = {} --a阵营 pvp:发起者 pve:玩家
    arg.bcamp = {} --b阵营 pvp:接收方 pve:怪物
    ---记录战斗
    arg.batid = battles.id + 1
    battles.id = arg.batid
    battles.map[arg.batid] = arg
end

---删除战斗数据
function this:delete(arg)
    battles.map[arg.batid] = nil
end

---构造函数
function this:ctor()
    super.ctor(self)
end

function this:launch(arg)
    super.launch(self)
    self:async(self.process, arg)
end

function this:joinACamp(arg, obj)
    table.insert(arg.acamp, obj)
end

function this:joinBCamp(arg, obj)
    table.insert(arg.bcamp, obj)
end

---遍历所有对象
function this:for2Camp(callback, that, ...)
    for sort, obj in ipairs(self._acamp) do
        callback(that, true, sort, obj, ...)
    end
    for sort, obj in ipairs(self._bcamp) do
        callback(that, false, sort, obj, ...)
    end
end

---遍历a阵营对象
function this:forACamp(callback, that, ...)
    for sort, obj in ipairs(self._acamp) do
        callback(that, true, sort, obj, ...)
    end
end

---遍历b阵营对象
function this:forBCamp(callback, that, ...)
    for sort, obj in ipairs(self._acamp) do
        callback(that, false, sort, obj, ...)
    end
end

---战斗处理过程
function this:process(arg)
    ---战斗初始处理
    self:infInit(arg)
    ---广播战斗开始
    self:msgStart(arg)
    ---战斗循环处理
    arg.round = 0
    while arg.round <= arg.maxRound do
        arg.round = arg.round + 1
    end
end

---@class round_battle_info 回合战斗信息
---@field kind  number @战斗类型
---@field rcnt  number @最大回合
---@field rsec  number @回合间隔

return this
