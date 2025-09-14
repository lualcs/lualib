local single = reload("global.single")
local movie = reload("plugins.game.single.movie")
single.movie = single.movie or movie.new()
return single.movie
