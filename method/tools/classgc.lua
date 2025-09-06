return function (self)
    self:gcback()
    print("class gc file:", self.__file)
end
