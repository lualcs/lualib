local weak = reload("tools.weak")
return function ()
    return {
        id = 0,
        map = weak()
    }
end
