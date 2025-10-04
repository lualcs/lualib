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

---异步标记
local function comark(carg)
    local counter = carg.counter or 0
    carg.counter = counter + 1
end

---异步确认
local function confirm(carg)
    local counter = carg.counter or 0
    carg.counter = counter - 1
    if 1 == counter then
        carg:coback()
    end
end

---延后确认
local function codefer(carg)
    carg:comark()
    if not carg.defer then
        function carg.defer()
            carg:confirm()
        end
    end
    return carg.defer
end

return function (func, ...)
    local co = cowork()
    local carg = newt()
    carg.co = co
    carg.await = await
    carg.coback = coback
    carg.codata = codata
    carg.codelay = codelay
    carg.comark = comark
    carg.confirm = confirm
    carg.codefer = codefer
    co(func, { carg, ... })
end
