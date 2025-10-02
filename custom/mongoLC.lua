local newt = reload("newt")
local delt = reload("delt")
local delts = reload("delts")
local class = reload("class")
local super = reload("super.basic")
local mongoC = require("mongoC")
local conver = require("beson.conver")

local treply = {
    sour = 1,
    gets = 2,
}

---@class mongoLC : super.basic
local this = class(super)

function this:ctor(name, info)
    super.ctor(self)
    self._name = name
    self._ip = info.ip
    self._port = info.port
    self._db = info.db
    self._user = info.user
    self._password = info.password
    self._cook = 0
    self._watch = {}
    self:closure()
end

function this:hand()
    return function (hand)
        self._hand = hand
        return self
    end
end

function this:cook()
    local cookid = self._cook
    cookid = cookid + 1
    self._cook = cookid
    return cookid
end

function this:launch()
    mongoC.new(self._name, self._ip, self._port, self._db, self._user, self._password, self)
    return self:hand()
end

function this:auth()
    local hand = self._hand
    hand.auth()
end

function this:closure()
    local watch = self._watch
    self._closure = function (callback, ...)
        ---保存监听信息
        local info = newt()
        watch[self._cook] = info

        ---记录回调函数
        info.f = callback
        info.ireply = self._ireply
        ---保存携带参数(用于避免不断产生闭包的情况)
        local vlen = select("#", ...)
        local args = newt()
        info.args = args
        for i = 1, vlen do
            local arg = select(i, ...)
            table.insert(args, arg)
        end

        ---标记需要回调
        mongoC.callback(self._cook)
    end
end

function this:watch(ireply)
    self._ireply = ireply
    return self._closure
end

function this:reply(cook, ...)
    local info = self._watch[cook]
    self._watch[cook] = nil
    if info then
        local ireply = info.ireply
        if ireply == treply.gets then
            self:listpush(info.args, ...)
        else
            self:nonepush(info.args, ...)
        end
        ---追加返回参数
        delts(info.f(table.unpack(info.args)))
        ---回收数据
        delt(info.args)
        delt(info)
        return
    end
    local hand = self._hand
    hand.reply(...)
end

function this:nonepush(args, ...)
    local len = select("#", ...)
    for i = 1, len do
        local arg = select(i, ...)
        table.insert(args, arg)
        conver(arg)
    end
end

function this:listpush(args, ...)
    local len = select("#", ...)
    local lis = newt()
    for i = 1, len do
        local arg = select(i, ...)
        table.insert(lis, arg)
        conver(arg)
    end
    args[1] = lis
end

function this:add(collection, data)
    local cookid = self:cook()
    mongoC.add(cookid, self._name, collection, data)
    return self:watch(treply.sour)
end

function this:del(collection, data)
    local cookid = self:cook()
    mongoC.del(cookid, self._name, collection, data)
    return self:watch(treply.sour)
end

function this:dels(collection, data)
    local cookid = self:cook()
    mongoC.dels(cookid, self._name, collection, data)
    return self:watch(treply.sour)
end

function this:set(collection, data)
    local cookid = self:cook()
    mongoC.set(cookid, self._name, collection, data)
    return self:watch(treply.sour)
end

function this:get(collection, data)
    local cookid = self:cook()
    mongoC.get(cookid, self._name, collection, data)
    return self:watch(treply.sour)
end

function this:gets(collection, data)
    local cookid = self:cook()
    mongoC.gets(cookid, self._name, collection, data)
    return self:watch(treply.gets)
end

function this:empty()
    local cookid = self:cook()
    mongoC.empty(cookid, self._name)
    return self:watch(treply.sour)
end

function this:await(carg)
    self:empty()(self.coback, self, carg)
    super.await(self, carg)
end

return this
