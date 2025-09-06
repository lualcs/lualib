local clear = reload("table.opt.clear")
local clone = reload("table.opt.clone")
local ifTable = reload("ifTable")
local ifFunction = reload("ifFunction")
local map = {}
return function(nbody)
    clear(map)
    for t, code in pairs(nbody) do
        if ifFunction(code) then
            if ifTable(t) then
                map[table.concat(t)] = code
            else
                ---default
                map[t] = code
            end
        else
            ---point
            map[table.concat(t)] = table.concat(code)
        end
    end
    clone(map, nbody)
    return nbody
end
