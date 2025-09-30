local newt = reload("newt")
local delt = reload("delt")
local delts = reload("delts")
local class = reload("class")
local super = reload("super.basic")
local mysqlC = require("mysqlC")

local empty = {}

local treply = {
    select = 1,
}

---@class mysqlLC : super.basic
local this = class(super)

function this:ctor(name, info)
    super.ctor(self)
    self._name = name
    self._ip = info.ip
    self._port = info.port
    self._db = info.db
    self._charset = info.charset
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
    mysqlC.new(self._name, self._ip, self._port, self._db, self._charset, self._user, self._password, self)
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
        mysqlC.callback(self._cook)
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
        if ireply == treply.select then
            self:selectpush(info.args, ...)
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
    end
end

function this:selectpush(args, fields, rows)
    if fields and rows then
        local col = #fields
        for _, row in ipairs(rows) do
            for i = 1, col do
                local key = fields[i]
                local val = row[i]
                row[i] = nil
                row[key] = val
            end
        end
        table.insert(args, rows)
        delt(fields)
    else
        table.insert(args, newt())
    end
end

function this:insert(sql, ...)
    local cookid = self:cook()
    mysqlC.insert(cookid, self._name, sql, ...)
    return self:watch(false)
end

function this:update(sql, ...)
    local cookid = self:cook()
    mysqlC.update(cookid, self._name, sql, ...)
    return self:watch(false)
end

function this:delete(sql)
    local cookid = self:cook()
    mysqlC.delete(cookid, self._name, sql)
    return self:watch(false)
end

function this:select(sql)
    local cookid = self:cook()
    mysqlC.select(cookid, self._name, sql)
    return self:watch(treply.select)
end

function this:create(sql)
    local cookid = self:cook()
    mysqlC.create(cookid, self._name, sql)
    return self:watch(false)
end

function this:drop(sql)
    local cookid = self:cook()
    mysqlC.drop(cookid, self._name, sql)
    return self:watch(false)
end

function this:alter(sql)
    local cookid = self:cook()
    mysqlC.alter(cookid, self._name, sql)
    return self:watch(false)
end

function this:truncate(sql)
    local cookid = self:cook()
    mysqlC.truncate(cookid, self._name, sql)
    return self:watch(false)
end

function this:explain(sql)
    local cookid = self:cook()
    mysqlC.explain(cookid, self._name, sql)
    return self:watch(false)
end

function this:show(sql)
    local cookid = self:cook()
    mysqlC.show(cookid, self._name, sql)
    return self:watch(false)
end

function this:set(sql)
    local cookid = self:cook()
    mysqlC.set(cookid, self._name, sql)
    return self:watch(false)
end

function this:use(sql)
    local cookid = self:cook()
    mysqlC.use(cookid, self._name, sql)
    return self:watch(false)
end

function this:await(carg)
    local sql = "show databases;"
    self:show(sql)(self.coback, self, carg)
    super.await(self, carg)
end

return this
