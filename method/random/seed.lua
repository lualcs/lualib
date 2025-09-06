return function ()
    local seed = tostring(os.time()):reverse():sub(1, 7)
    return tonumber(seed)
end
