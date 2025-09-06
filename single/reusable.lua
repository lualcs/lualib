local single = reload("global.single")
local reusable = reload("reusable")
single.reusable = single.reusable or reusable.new()
return single.reusable
