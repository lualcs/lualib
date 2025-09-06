local cdkeys = reload("cdkeys")
return function (uid)
    cdkeys[uid] = true
end
