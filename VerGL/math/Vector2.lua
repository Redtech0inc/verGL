local metatable1
Vector2 = {
    add = function (self, vec)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
        if getmetatable(vec) == metatable1 then
            return Vector2:new(self.x+vec.x,self.y+vec.y)
        elseif type(vec) == "number" then
            return Vector2:new(self.x+vec,self.y+vec)
        else error("other argument is not a Vector2 or number") end
    end,

    sub = function (self, vec)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
        if getmetatable(vec) == metatable1 then
            return Vector2:new(self.x-vec.x,self.y-vec.y)

        elseif type(vec) == "number" then
            return Vector2:new(self.x-vec,self.y-vec)

        else error("other argument is not a Vector2 or number") end
    end,

    mul = function (self, vec)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

        if getmetatable(vec) == metatable1 then
            return Vector2:new(self.x*vec.x,self.y*vec.y)

        elseif type(vec) == "number" then
            return Vector2:new(self.x*vec,self.y*vec)

        else error("other argument is not a Vector2 or number") end
    end,

    div = function (self, vec)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

        if getmetatable(vec) == metatable1 then
            return Vector2:new(self.x/vec.x,self.y/vec.y)

        elseif type(vec) == "number" then
            return Vector2:new(self.x/vec,self.y/vec)

        else
            error("other argument is not a Vector2 or number")
        end
    end,

    unm = function (self)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

        return Vector2:new(-self.x,-self.y)
    end,

    tostring = function (self)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

        return "{"..self.x..","..self.y.."}"
    end,

    equals = function (self, vec)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
        if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

        if self.x ~= vec.x then return false
        elseif self.y ~= vec.y then return false
        else return true end
    end,

    lengthSqr = function (self)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

        return self.x * self.x + self.y * self.y
    end,

    length = function (self)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

        return math.sqrt(self:lengthSqr())
    end,

    normalize = function(self)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

        local len = self:length()
        if len == 0 then
            return Vector2:new(0,0)
        end

        return self:mul(1 / len)
    end,

    dot = function (self, vec)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
        if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

        return self.x * vec.x + self.y * vec.y
    end,

    cross = function (self, vec)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
        if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

        return self.x*vec.y - self.y*vec.x
    end,

    distanceSqr = function (self, vec)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
        if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

        local difX, difY = self.x-vec.x, self.y-vec.y
        return difX*difX + difY*difY
    end,

    distance = function (self, vec)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
        if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

        return math.sqrt(self:distanceSqr(vec))
    end,

    floor = function (self)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
        return Vector2:new(math.floor(self.x),math.floor(self.y))
    end,

    ceil = function (self)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
        return Vector2:new(math.ceil(self.x),math.ceil(self.y))
    end,

    copy = function (self)
        if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

        return Vector2:new(self.x,self.y)
    end,

    totable = function(self)
        return {self.x,self.y}
    end,

    getMetatable = function ()
        return metatable1
    end
}

metatable1 = {
    __name = "Vector2",
    __index = Vector2,
    __add = Vector2.add,
    __sub = Vector2.sub,
    __mul = Vector2.mul,
    __div = Vector2.div,
    __unm = Vector2.unm,
    __tostring = Vector2.tostring,
    __eq = Vector2.equals,
}

function Vector2:new(x,y)
    local obj = {}

    --always has to be a number (cannot be nil)
    obj.x = x
    obj.y = y
    if type(obj.x) ~= "number" then obj.x = 0 end
    if type(obj.y) ~= "number" then obj.y = 0 end

    return setmetatable(obj, metatable1)
end