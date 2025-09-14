local class = reload("class")
local seed = reload("random.seed")
local randLCG = reload("randLCG")
local super = reload("super.basic")
local movie = reload("battle.movie")
local timer = reload("single.timer")
local battles = reload("global.battles")
---@class cross_battle
local this = class(super)

local status = {
    init = "init",
    trun = "trun",
    over = "over"
}

---@param kind string @战斗类型
function this:ctor(kind)
    super.ctor(self)
    self:clear(kind)
    self:init()
end

function this:init()
    self.id = battles.id + 1
    battles.id = self.id
    battles.map[self.id] = self
end

---对象释放
function this:gcback()
    battles.map[self.id] = nil
end

function this:launch(cfg)
    super.launch(self)
    local tid, node = timer:appendEver(cfg.loopMS or 3, self.loop, self, cfg)
    self._tid = tid
    self._tnode = node
end

function this:clear(kind)
    ---战斗类型 pve|pvp
    self._kind = kind
    ---a阵营 pve-玩家方 pvp-发起阵营
    ---@type any[]
    self._acamp = {}
    ---b阵营 pve-怪物方 pvp-被挑战阵营
    ---@type any[]
    self._bcamp = {}
    ---战斗状态处理
    self._status = status.init
    self._sfunc = {
        init = self.init, ---战斗初始化
        trun = self.trun, ---战斗回合中
        over = self.over  ---战斗结束
    }

    ---战斗组件对象
    self._movie = movie.new(self)

    ---战斗随机对象
    self._iseed = seed()
    self._orand = randLCG.new(self._iseed)
end

---遍历所有对象
function this:forCombatant(callback, that, ...)
    for sort, obj in ipairs(self._acamp) do
        callback(that, true, sort, obj, ...)
    end
    for sort, obj in ipairs(self._bcamp) do
        callback(that, false, sort, obj, ...)
    end
end

---遍历a阵营对象
function this:forAttackCamp(callback, that, ...)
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

---战斗回合循环处理
function this:loop(cfg)
    local keyStatus = self._status
    local callback = self._sfunc[keyStatus]
    assert(callback, "invalid status")
    callback(self, cfg)
end

---战斗初始化处理
function this:init(cfg)
    ---计算A阵营平均等级
    ---计算B阵营平均等级
end

function this:trun(cfg)
    self._movie:trun(cfg)
end

function this:over(cfg)
    ---删除定时
    local tnode = self._tnode
    timer:removeFirst(tnode)
    self._tid = nil
    self._tnode = nil
    ---战斗结算
end

return this
