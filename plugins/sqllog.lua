local class = reload("class")
local super = reload("super.basic")
local midws = reload("global.midws")
local insert = reload("mysql.insert")
local batlog = reload("mysql.batlog")

---@class sqllog : super.basic @sqllog类
local this = class(super)

function this:ctor()
    super.ctor(self)
end

function this:launch(carg)
    super.launch(self)
    ---获取批量标识
    local key = string.format("global:hash:%d:data", midws.rdb._r.zone)
    midws.rdb.hget(key, "sqllog:globalSort", carg.coback, carg)
    local str = carg:await()
    self.bid = tonumber(str) or 0

    ---生成宠物日志-批量插入
    batlog(insert, "tbl_log_pet", {

    })
end

function this:petLog()
end

function this:itemLog()
end

function this:moneyLog()

end

return this

--[[

    global:hash:zone:data = {
        ["sqllog:globalSort"] = 自增标识
    }

]]
