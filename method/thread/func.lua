local newt = reload("newt")
local cowork = reload("thread.work")
local delay = reload("timer.delayms")

---挂起
local function await(carg, ...)
    return coroutine.yield(...)
end

---恢复
local function coback(carg, ...)
    carg.co(...)
end

---数据
local function codata(carg, data, key, ret)
    data[key] = ret
end

---延迟
local function codelay(carg, ms)
    delay(carg, carg, ms)
    carg:await()
end

return function (func, ...)
    local co = cowork()
    local carg = newt()
    carg.co = co
    carg.await = await
    carg.coback = coback
    carg.codata = codata
    carg.codelay = codelay
    co(func, { carg, ... })
end
