local spdlog = reload("spdlogC")
local single = reload("global.single")
single.mlog = single.mlog or {}
return function (mod)
    local obj = single.mlog[mod]
    if not obj then
        obj = spdlog.new(mod, mod)
        obj:launch()
    end
    single.mlog[mod] = obj
    return obj
end
