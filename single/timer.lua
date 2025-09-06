local single = reload("global.single")
local timer = reload("timer")
single.timer = single.timer or timer.new()
return single.timer
