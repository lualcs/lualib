local ifString = reload("ifString")
local function isCurlyBraced(str)
    if not ifString(str) then
        return false
    end
    -- 使用模式匹配检查字符串是否以 '{' 开头并以 '}' 结尾
    local ok = str:match("^%{.*%}$")
    return ok
end

return isCurlyBraced
