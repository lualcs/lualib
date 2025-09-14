local single = reload("global.single")
local battle = reload("plugins.game.single.battle")
single.battle = single.battle or battle.new()
return single.battle
