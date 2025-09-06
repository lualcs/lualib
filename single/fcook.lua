local single = reload("global.single")
local fauto = reload("fauto")
single.fcook = single.fcook or fauto()
return single.fcook
