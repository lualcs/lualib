---获取一个协程准备工作
local codile = reload("global.codile")
return function ()
    local co = table.remove(codile)
    if not co then
        co = coroutine.wrap(function ()
            while true do
                ---协程执行处理
                local func, self, arg = coroutine.yield(true)
                func(self, arg, table.unpack(arg.ls))
                ---协程执行回收
                if self and arg then
                    ---协程结束
                    self:coexit(arg)
                    ---协程回收
                    self:cofork(arg)
                end
            end
        end)
        co() --创建的时候要运行一次
    end
    return co
end
