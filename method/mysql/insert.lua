local clear = reload("table.opt.clear")
local akeys = reload("map.akeys")
local newt = reload("newt")
local delt = reload("delt")
local cache = newt()

---插入函数
---@param tname string 表名
---@param sfields string 字段表字符串
---@param fcount number 字段数量
---@param... any 字段值
local function insert(tname, sfields, fcount, ...)
    ---集合
    local map = cache[tname] or newt()
    cache[tname] = map
    ---列表
    local list = map[sfields] or newt()
    map[sfields] = list
    if not next(list) then
        local fmt = "insert into %s(%s)values"
        fmt = fmt:format(tname, sfields)
        table.insert(list, fmt)
    end
    ---参数
    local args = newt()
    local count = select('#', ...)
    for i = 1, count do
        local arg = select(i, ...)
        if nil == arg then
            arg = 'NULL'
        elseif false == arg then
            arg = '0'
        elseif true == arg then
            arg = '1'
        end
        table.insert(args, arg)
    end
    assert(#args == fcount, "参数数量不匹配")
    local strarg = table.concat(args, ',')
    table.insert(list, '(')
    table.insert(list, strarg)
    table.insert(list, ')')
    table.insert(list, ',\n')
    delt(args)
end

---完成联合
---@param tname string 表名
---@param sfields string 字段表联合字符串
local function concat(tname, sfields)
    ---集合
    local map = cache[tname] or newt()
    cache[tname] = map
    ---列表
    local list = map[sfields] or newt()
    map[sfields] = list
    local len = #list
    if len <= 0 then
        return
    end
    list[len] = ';'
    local sql = table.concat(list)
    clear(list)
    return sql
end

---生成函数
---@param tname string 表名
---@param tfields table<string,number> 字段表{[name] = sort}
---@return function appendf(...) 插入函数
---@return function concatf() 完成联合函数
local function generic(tname, tfields)
    local tflist = akeys(tfields, newt())
    local fcount = #tflist
    local sfields = table.concat(tflist, ',')
    local function appendf(...)
        return insert(tname, sfields, fcount, ...)
    end
    local function concatf()
        return concat(tname, sfields)
    end
    return appendf, concatf
end

return generic
