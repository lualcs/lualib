---回收一个携程,并且判断是否死亡
local codile = reload("global.codile")
return function (co)
    table.insert(codile, co)
end
