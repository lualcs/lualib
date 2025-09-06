local reusable = require("single.reusable")
return function(narr, nrec)
    return reusable:get(narr, nrec)
end
