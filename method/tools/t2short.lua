local ifTable = reload("ifTable")
local ifNumber = reload("ifNumber")
local ifBoolean = reload("ifBoolean")
local ifString = reload("ifString")
local ifSymbol = reload("ifSymbol")
local clear = reload("table.opt.clear")

local tmap = {}

local index = 0

local function tinsert(t, v)
    if nil == v then
        return
    end
    index = index + 1
    t[index] = v
end

---table转字符串
---@param list 	string[]  						@存储字符串
---@param val  	table	 						@lua-table
---@param level	number|nil	 					@递归深度
---@param key	number|boolean|string|table|nil	@归属key值
local function _t2sList(list, val, level, key)
    if ifString(val) then
        tinsert(list, val)
    elseif not ifTable(val) then
        tinsert(list, tostring(val))
    end

    level = level or 0
    local indent

    if level > 0 then
        indent = string.rep("\t", level)
    else
        indent = ""
    end

    if ifString(key) then
        if ifSymbol(key) then
            tinsert(list, "\r\n")
            tinsert(list, indent)
            tinsert(list, key)
            tinsert(list, " = ")
            tinsert(list, "{")
        else
            tinsert(list, "\r\n")
            tinsert(list, indent)
            tinsert(list, "[\"")
            tinsert(list, tostring(key))
            tinsert(list, "\"]")
            tinsert(list, " = ")
            tinsert(list, "{")
        end
    elseif ifNumber(key) then
        tinsert(list, "\r\n")
        tinsert(list, indent)
        tinsert(list, "[")
        tinsert(list, tostring(key))
        tinsert(list, "]")
        tinsert(list, " = ")
        tinsert(list, "{")
    elseif ifTable(key) then
        _t2sList(list, key, level)
        tinsert(list, "\r\n")
        tinsert(list, "\r\n")
        tinsert(list, indent)
        tinsert(list, " = ")
        tinsert(list, "\r\n")
    elseif ifBoolean(key) then
        tinsert(list, "[")
        tinsert(list, tostring(key))
        tinsert(list, "]")
    else
        tinsert(list, "{")
    end

    if ifTable(val) then
        tinsert(list, indent)
    else
        return
    end

    for k, v in pairs(val) do
        --v是table k非table
        if ifTable(v) then
            if not tmap[v] then
                tmap[v] = true
                _t2sList(list, v, level + 1, k)
            end
        else
            tinsert(list, "\r\n")
            tinsert(list, indent)
            tinsert(list, "\t")

            if ifString(k) then
                if ifSymbol(k) then
                    tinsert(list, k)
                else
                    tinsert(list, "[\"")
                    tinsert(list, k)
                    tinsert(list, "\"]")
                end

                tinsert(list, " = ")

                if ifString(v) then
                    tinsert(list, "\"")
                    tinsert(list, v)
                    tinsert(list, "\"")
                else
                    tinsert(list, tostring(v))
                end
            else
                tinsert(list, "[")
                tinsert(list, tostring(k))
                tinsert(list, "]")
                tinsert(list, " = ")

                if ifString(v) then
                    tinsert(list, "\"")
                    tinsert(list, v)
                    tinsert(list, "\"")
                else
                    tinsert(list, tostring(v))
                end
            end

            tinsert(list, ",")
        end
    end

    tinsert(list, "\r\n")
    tinsert(list, indent)

    if level > 0 then
        tinsert(list, "},")
    else
        tinsert(list, "}")
    end
end

local copy1 = {}

---table转字符串
---@param  v table|string|function|thread|userdata|userdata
---@param  b string|nil @开头字符串
---@param  e string|nil @结尾字符串
---@param i number|nil @索引
---@return number,table
return function (v, b, e, i)
    index = i or 0
    clear(tmap)
    ---@type string[]
    local list = copy1
    if ifTable(v) then
        tmap[v] = true
        tinsert(list, b)
        _t2sList(list, v, 0)
        tinsert(list, e)
        return index, list
    end

    tinsert(list, b)
    tinsert(list, tostring(v))
    tinsert(list, e)
    return index, list
end
