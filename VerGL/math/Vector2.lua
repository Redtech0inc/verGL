--#include Vector3.lua

local metatable1
Vector2 = {}

---creates a new Vector2 object
---@param x number|nil the x coordinate of this vector, 0 by default
---@param y number|nil the y coordinate of this vector, 0 by default
---@return Vector2 vec the vector representing the two given coordinates
function Vector2.new(x,y)
    local obj = {}

    --always has to be a number (cannot be nil)
    obj.x = x
    obj.y = y
    if type(obj.x) ~= "number" then obj.x = 0 end
    if type(obj.y) ~= "number" then obj.y = 0 end

    return setmetatable(obj, metatable1)
end

---adds a Vector2 or number to this Vector2
---@param vec Vector2|number if given a Vector2 adds vec.x to self.x and vec.y to self.y, if given a number adds the number to self.x and self.y
---@return Vector2 result a new vector that reflects the result of this operation
---@warn will throw if given value isn't a number or Vector2
function Vector2:add(vec)
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
    if getmetatable(vec) == metatable1 then
        return Vector2.new(self.x+vec.x,self.y+vec.y)
    elseif type(vec) == "number" then
        return Vector2.new(self.x+vec,self.y+vec)
    else error("other argument is not a Vector2 or number") end
end

---subtracts a Vector2 or number from this Vector2
---@param vec Vector2|number if given a Vector2 subtracts vec.x from self.x and vec.y from self.y, if given a number subtracts the number from self.x and self.y
---@return Vector2 result a new vector that reflects the result of this operation
---@warn will throw if given value isn't a number or Vector2
function Vector2:sub(vec)
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
    if getmetatable(vec) == metatable1 then
        return Vector2.new(self.x-vec.x,self.y-vec.y)

    elseif type(vec) == "number" then
        return Vector2.new(self.x-vec,self.y-vec)

    else error("other argument is not a Vector2 or number") end
end

---multiplies a Vector2 or number with this Vector2
---@param vec Vector2|number if given a Vector2 multiplies vec.x with self.x and vec.y with self.y, if given a number multiplies the number with self.x and self.y
---@return Vector2 result a new vector that reflects the result of this operation
---@warn will throw if given value isn't a number or Vector2
function Vector2:mul(vec)
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

    if getmetatable(vec) == metatable1 then
        return Vector2.new(self.x*vec.x,self.y*vec.y)

    elseif type(vec) == "number" then
        return Vector2.new(self.x*vec,self.y*vec)

    else error("other argument is not a Vector2 or number") end
end

---divides this Vector2 by a Vector2 or number 
---@param vec Vector2|number if given a Vector2 divides self.x by vec.x and self.y by vec.y, if given a number divides self.x and self.y by that number
---@return Vector2 result a new vector that reflects the result of this operation
---@warn will throw if given value isn't a number or Vector2
function Vector2:div(vec)
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

    if getmetatable(vec) == metatable1 then
        return Vector2.new(self.x/vec.x,self.y/vec.y)

    elseif type(vec) == "number" then
        return Vector2.new(self.x/vec,self.y/vec)

    else
        error("other argument is not a Vector2 or number")
    end
end

---reverses the singing of this Vector2
---@return Vector2 result the same vector multiplied by -1
function Vector2:unm()
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

    return Vector2.new(-self.x,-self.y)
end

---gives a string representation of this Vector2
---@return String text a string with format `{x,y}`
function Vector2:tostring()
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

    return "{"..self.x..","..self.y.."}"
end

---compares if two Vector2s are equal
---@param vec Vector2 the other vector you want to check equality for
---@return boolean result `true` if vec.x equals self.x and vec.y equals self.y
function Vector2:equals(vec)
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
    if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

    if self.x ~= vec.x then return false
    elseif self.y ~= vec.y then return false
    else return true end
end

---retrieves length of the vector
---@return number result the pythagorean theorem applied
---@warn can be inaccurate because `math.sqrt` is not applied at the end useful for fast crude measurements
function Vector2:lengthSqr()
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

    return self.x * self.x + self.y * self.y
end

---retrieves length of the vector
---@return number result the pythagorean theorem applied with the square root retrieved at the end
function Vector2:length()
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

    return math.sqrt(self:lengthSqr())
end

---normalizes this Vector2
---@return Vector2 normVec a vector whose length is 1
function Vector2:normalize()
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

    local len = self:length()
    if len == 0 then
        return Vector2.new(0,0)
    end

    return self:mul(1 / len)
end

---dots this Vector2 with another Vector2
---@param vec Vector2 the other Vector2
---@return number result the scaled alignment of vec along this Vector2
function Vector2:dot(vec)
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
    if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

    return self.x * vec.x + self.y * vec.y
end

---calculates the 2D cross product with another Vector2
---@param vec Vector2 the other Vector2
---@return number result the signed area of the parallelogram formed by both Vector2s
function Vector2:cross(vec)
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
    if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

    return self.x*vec.y - self.y*vec.x
end

---finds the distance between two Vector2s
---@param vec Vector2 the vector you want to measure the distance to
---@return number result the squared distance between the two Vector2s
---@warn `math.sqrt` is not applied at the end, useful for fast crude measurements
function Vector2:distanceSqr(vec)
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
    if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

    local difX, difY = self.x-vec.x, self.y-vec.y
    return difX*difX + difY*difY
end

---finds the distance between two Vector2s
---@param vec Vector2 the vector you want to measure the distance to
---@return number result the distance between the two Vector2s
function Vector2:distance(vec)
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
    if getmetatable(vec) ~= metatable1 then error("other argument is not a Vector2") end

    return math.sqrt(self:distanceSqr(vec))
end

---applies `math.floor()` to this Vector2
---@return Vector2 result a vector only consisting of integers
function Vector2:floor()
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
    return Vector2.new(math.floor(self.x),math.floor(self.y))
end

---applies `math.ceil()` to this Vector2
---@return Vector2 result a vector only consisting of integers
function Vector2:ceil()
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end
    return Vector2.new(math.ceil(self.x),math.ceil(self.y))
end

---creates a separate copy of this Vector2
---@return Vector2 copy a copy, with the same values, that is disconnected from its template
function Vector2:copy()
    if getmetatable(self) ~= metatable1 then error("self is not a Vector2") end

    return Vector2.new(self.x,self.y)
end

---turns this Vector2 into a Vector3 object
---@return Vector3 vec3 the same vector with 0 for its z coordinate
---@see Vector3 Vector3 a 3 dimensional vector class
function Vector2:toVector3()
    return Vector3.new(self.x,self.y,0)
end

---turns this Vector2 into a table
---@return table vecTbl a table with `[1]` being x and `[2]` being y
function Vector2:totable()
    return {self.x,self.y}
end

function Vector2.getMetatable()
    return metatable1
end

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