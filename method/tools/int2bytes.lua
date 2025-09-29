---整数转字符串|二进制
return function (num, size)
    local bytes = {}
    for i = 1, size do
        bytes[i] = string.char(num % 256)
        num = math.floor(num // 256)
    end
    return table.concat(bytes)
end
