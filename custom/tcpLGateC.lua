local class = reload("class")
local tcpC = require("tcpGateC")
local super = reload("super.basic")

---@class tcpLGateC : super.basic @网关客户端类
local this = class(super)

function this:ctor(name, ip, port)
    super.ctor(self)
    self._name = name
    self._ip = ip
    self._port = port
end

function this:hand()
    return function (hand)
        self._hand = hand
    end
end

function this:launch()
    self._id = tcpC.link(self._name, self._ip, self._port, self)
    return self:hand()
end

---连接消息
function this:accept()
    local hand = self._hand
    hand.accept()
end

function this:forward_add(map)
    tcpC.forward_add(self._name, map)
end

function this:forward_del(map)
    tcpC.forward_del(self._name, map)
end

function this:forward_cls()
    tcpC.forward_cls(self._name)
end

return this
