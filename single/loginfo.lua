local spdlog = reload("service.spdlog")
return function (...)
    return spdlog:info(...)
end
