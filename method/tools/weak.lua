return function ()
    ---返回一个弱表对象
    return setmetatable({}, { __mode = "k" })
end
