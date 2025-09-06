---是否存在某个值
---@param t  table<any,any> @表数据
---@param v  any 			@值数据
---@return boolean|any 	@存在返回true，不存在返回false或nil
return function (t, v)
    for _k, _v in pairs(t) do
        if _v == v then
            return _k
        end
    end

    return false
end
