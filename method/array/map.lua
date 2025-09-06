local clear = reload("table.opt.clear")

---统计映射
---@param arr any[] @数组
---@param out table @引用
---@return table<any,number>
return function (arr, out)
    local map = clear(out) or {}

    for _, v in ipairs(arr) do
        map[v] = (map[v] or 0) + 1
    end

    return map
end
