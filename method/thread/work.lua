local cofork = reload("thread.fork")
local codile = reload("global.codile")
return function()
    ---暂时不能放上面
    local delt = reload("delt")
    local co = table.remove(codile)
    if not co then
        co = coroutine.wrap(function()
            while true do
                ---协程执行处理
                local func, list = coroutine.yield(true)
                func(table.unpack(list))
                ---协程执行回收
                local self = list.self
                local carg = list.carg
                if self and carg then
                    ---协程结束
                    self:coexit(carg)
                    ---协程回收
                    self:cofork(carg)
                else
                    ---协程回收
                    cofork(carg)
                end
                delt(list)
            end
        end)
        co() --创建的时候要运行一次
    end
    return co
end
