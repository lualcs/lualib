return function ()
    ---返回一个弱表对象
    return setmetatable({
            id = 0,
            map = {}
        },
        {
            __mode = "k"
        })
end
