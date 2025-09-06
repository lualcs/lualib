local insert = require("mysql.insert")
local timer = require("single.timer")

---批量写入日志
return function (mdb, tname, tfields)
    local appendf, concatf = insert(tname, tfields)
    local lognums = 0

    ---缓存数据入库
    local function logs(mdb)
        local sql = concatf()
        if not sql then
            return
        end
        mdb:insert(sql)
        lognums = 0
    end

    ---插入日志缓存
    return function (...)
        appendf(...)
        lognums = lognums + 1
        if lognums >= 50 then
            logs()
        else
            ---更新定时
            timer:minuteFirstBy(tname, 1, logs, mdb)
        end
    end
end
