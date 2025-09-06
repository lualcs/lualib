local timer = require("single.timer")
return function (self, arg, ms)
    return timer:appendCall(ms, self.coback, self, arg)
end
