---遍历查找
return function (t, f)
    for k, v in pairs(t) do
        if v == f then
            return k
        end
    end
end
