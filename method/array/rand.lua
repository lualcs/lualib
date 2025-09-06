---随机元素
---@param tab any[] @表
---@return any @随机元素
return function (tab)
    local who = math.random(1, #tab)
    return tab[who]
end
