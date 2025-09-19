---宠物固定0~4 种随机范围
local paramRT = {
    { -20, 20 },
    { -30, 30 },
    { -40, 40 },
    { -50, 50 },
    { -60, 60 },
}
---计算宠物升级属性
return function (arg)
    if not arg.isPet then
        assert(false, "not pet")
    end


end
