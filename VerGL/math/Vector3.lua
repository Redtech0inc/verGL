local metatable0
Vector3 = {
    add = function (self, vec)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
        if getmetatable(vec) == metatable0 then
            return Vector3:new(self.x+vec.x,self.y+vec.y,self.z+vec.z)
        elseif type(vec) == "number" then
            return Vector3:new(self.x+vec,self.y+vec,self.z+vec)
        else error("other argument is not a Vector3 or number") end
    end,

    sub = function (self, vec)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
        if getmetatable(vec) == metatable0 then
            return Vector3:new(self.x-vec.x,self.y-vec.y,self.z-vec.z)

        elseif type(vec) == "number" then
            return Vector3:new(self.x-vec,self.y-vec,self.z-vec)

        else error("other argument is not a Vector3 or number") end
    end,

    mul = function (self, vec)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

        if getmetatable(vec) == metatable0 then
            return Vector3:new(self.x*vec.x,self.y*vec.y,self.z*vec.z)

        elseif type(vec) == "number" then
            return Vector3:new(self.x*vec,self.y*vec,self.z*vec)

        else error("other argument is not a Vector3 or number") end
    end,

    div = function (self, vec)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

        if getmetatable(vec) == metatable0 then
            return Vector3:new(self.x/vec.x,self.y/vec.y,self.z/vec.z)

        elseif type(vec) == "number" then
            return Vector3:new(self.x/vec,self.y/vec,self.z/vec)

        else
            error("other argument is not a Vector3 or number")
        end
    end,

    unm = function (self)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

        return Vector3:new(-self.x,-self.y,-self.z)
    end,

    tostring = function (self)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

        return "{"..self.x..","..self.y..","..self.z.."}"
    end,

    equals = function (self, vec)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
        if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

        if self.x ~= vec.x then return false
        elseif self.y ~= vec.y then return false
        elseif self.z ~= vec.z then return false
        else return true end
    end,

    lengthSqr = function (self)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

        return self.x * self.x + self.y * self.y + self.z * self.z
    end,

    length = function (self)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

        return math.sqrt(self:lengthSqr())
    end,

    normalize = function(self)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

        local len = self:length()
        if len == 0 then
            return Vector3:new(0,0,0)
        end

        return self:mul(1 / len)
    end,

    dot = function (self, vec)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
        if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

        return self.x * vec.x + self.y * vec.y + self.z * vec.z
    end,

    cross = function (self, vec)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
        if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

        return Vector3:new(
            self.y * vec.z - self.z * vec.y,
            self.z * vec.x - self.x * vec.z,
            self.x * vec.y - self.y * vec.x
        )
    end,

    distanceSqr = function (self, vec)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
        if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

        local difX, difY, difZ = self.x-vec.x, self.y-vec.y, self.z-vec.z
        return difX*difX + difY*difY + difZ*difZ
    end,

    distance = function (self, vec)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
        if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

        return math.sqrt(self:distanceSqr(vec))
    end,

    floor = function (self)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
        return Vector3:new(math.floor(self.x),math.floor(self.y),math.floor(self.z))
    end,

    ceil = function (self)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
        return Vector3:new(math.ceil(self.x),math.ceil(self.y),math.ceil(self.z))
    end,

    copy = function (self)
        if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

        return Vector3:new(self.x,self.y,self.z)
    end,

    totable = function(self)
        return {self.x,self.y,self.z}
    end,

    getMetatable = function ()
        return metatable0
    end
}

metatable0 = {
    __name = "Vector3",
    __index = Vector3,
    __add = Vector3.add,
    __sub = Vector3.sub,
    __mul = Vector3.mul,
    __div = Vector3.div,
    __unm = Vector3.unm,
    __tostring = Vector3.tostring,
    __eq = Vector3.equals,
}

function Vector3:new(x,y,z)
    local obj = {}

    --always has to be a number (cannot be nil)
    obj.x = x
    obj.y = y
    obj.z = z
    if type(obj.x) ~= "number" then obj.x = 0 end
    if type(obj.y) ~= "number" then obj.y = 0 end
    if type(obj.z) ~= "number" then obj.z = 0 end

    return setmetatable(obj, metatable0)
end