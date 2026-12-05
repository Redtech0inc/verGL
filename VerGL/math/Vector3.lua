local metatable0
Vector3 = {}

---creates a new Vector3 object
---@param x number|nil the x coordinate of this vector, 0 by default
---@param y number|nil the y coordinate of this vector, 0 by default
---@param z number|nil the z coordinate of this vector, 0 by default
---@return Vector3 vec the vector representing the three given coordinates
function Vector3.new(x,y,z)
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

---adds a Vector3 or number to this Vector3
---@param vec Vector3|number if given a Vector3 adds vec.x to self.x, vec.y to self.y and vec.z to self.z, if given a number adds the number to self.x, self.y and self.z
---@return Vector3 result a new vector that reflects the result of this operation
---@warn will throw if given value isn't a number or Vector3
function Vector3:add(vec)
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
    if getmetatable(vec) == metatable0 then
        return Vector3.new(self.x+vec.x,self.y+vec.y,self.z+vec.z)
    elseif type(vec) == "number" then
        return Vector3.new(self.x+vec,self.y+vec,self.z+vec)
    else error("other argument is not a Vector3 or number") end
end

---subtracts a Vector2 or number from this Vector3
---@param vec Vector3|number if given a Vector3 subtracts vec.x from self.x, vec.y from self.y and vec.z from self.z, if given a number subtracts the number from self.x, self.y and self.z
---@return Vector3 result a new vector that reflects the result of this operation
---@warn will throw if given value isn't a number or Vector3
function Vector3:sub(vec)
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
    if getmetatable(vec) == metatable0 then
        return Vector3.new(self.x-vec.x,self.y-vec.y,self.z-vec.z)

    elseif type(vec) == "number" then
        return Vector3.new(self.x-vec,self.y-vec,self.z-vec)

    else error("other argument is not a Vector3 or number") end
end

---multiplies a Vector3 or number with this Vector3
---@param vec Vector3|number if given a Vector3 multiplies vec.x with self.x, vec.y with self.y and vec.z with self.z, if given a number multiplies the number with self.x, self.y and self.z
---@return Vector3 result a new vector that reflects the result of this operation
---@warn will throw if given value isn't a number or Vector3
function Vector3:mul(vec)
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

    if getmetatable(vec) == metatable0 then
        return Vector3.new(self.x*vec.x,self.y*vec.y,self.z*vec.z)

    elseif type(vec) == "number" then
        return Vector3.new(self.x*vec,self.y*vec,self.z*vec)

    else error("other argument is not a Vector3 or number") end
end

---divides this Vector3 by a Vector3 or number 
---@param vec Vector3|number if given a Vector3 divides self.x by vec.x, self.y by vec.y and self.z by vec.z, if given a number divides self.x, self.y and self.z by that number
---@return Vector3 result a new vector that reflects the result of this operation
---@warn will throw if given value isn't a number or Vector3
function Vector3:div(vec)
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

    if getmetatable(vec) == metatable0 then
        return Vector3.new(self.x/vec.x,self.y/vec.y,self.z/vec.z)

    elseif type(vec) == "number" then
        return Vector3.new(self.x/vec,self.y/vec,self.z/vec)

    else
        error("other argument is not a Vector3 or number")
    end
end


---reverses the singing of this Vector3
---@return Vector3 result the same vector multiplied by -1
function Vector3:unm()
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

    return Vector3.new(-self.x,-self.y,-self.z)
end

---gives a string representation of this Vector3
---@return String text a string with format `{x,y}`
function Vector3:tostring()
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

    return "{"..self.x..","..self.y..","..self.z.."}"
end

---compares if two Vector3s are equal
---@param vec Vector3 the other vector you want to check equality for
---@return boolean result `true` if vec.x equals self.x, vec.y equals self.y and vec.z equals self.z
function Vector3:equals(vec)
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
    if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

    if self.x ~= vec.x then return false
    elseif self.y ~= vec.y then return false
    elseif self.z ~= vec.z then return false
    else return true end
end

---retrieves length of the vector
---@return number result the pythagorean theorem applied
---@warn can be inaccurate because `math.sqrt` is not applied at the end useful for fast crude measurements
function Vector3:lengthSqr()
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

    return self.x * self.x + self.y * self.y + self.z * self.z
end

---retrieves length of the vector
---@return number result the pythagorean theorem applied with the square root retrieved at the end
function Vector3:length()
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

    return math.sqrt(self:lengthSqr())
end

---normalizes this Vector3
---@return Vector3 normVec a vector whose length is 1
function Vector3:normalize()
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

    local len = self:length()
    if len == 0 then
        return Vector3.new(0,0,0)
    end

    return self:mul(1 / len)
end

---dots this Vector3 with another Vector3
---@param vec Vector3 the other Vector3
---@return number result the scaled alignment of vec along this Vector3
function Vector3:dot(vec)
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
    if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

    return self.x * vec.x + self.y * vec.y + self.z * vec.z
end

---calculates the 3D cross product with another Vector3
---@param vec Vector3 the other Vector3
---@return Vector3 result a vector perpendicular to both input Vector3s, whose magnitude equals the parallelogram's area
function Vector3:cross(vec)
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
    if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

    return Vector3.new(
        self.y * vec.z - self.z * vec.y,
        self.z * vec.x - self.x * vec.z,
        self.x * vec.y - self.y * vec.x
    )
end

---finds the distance between two Vector3s
---@param vec Vector3 the vector you want to measure the distance to
---@return number result the squared distance between the two Vector3s
---@warn `math.sqrt` is not applied at the end, useful for fast crude measurements
function Vector3:distanceSqr(vec)
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
    if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

    local difX, difY, difZ = self.x-vec.x, self.y-vec.y, self.z-vec.z
    return difX*difX + difY*difY + difZ*difZ
end

---finds the distance between two Vector3s
---@param vec Vector3 the vector you want to measure the distance to
---@return number result the distance between the two Vector3s
function Vector3:distance(vec)
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
    if getmetatable(vec) ~= metatable0 then error("other argument is not a Vector3") end

    return math.sqrt(self:distanceSqr(vec))
end

---applies `math.floor()` to this Vector3
---@return Vector3 result a vector only consisting of integers
function Vector3:floor()
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
    return Vector3.new(math.floor(self.x),math.floor(self.y),math.floor(self.z))
end

---applies `math.ceil()` to this Vector3
---@return Vector3 result a vector only consisting of integers
function Vector3:ceil()
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end
    return Vector3.new(math.ceil(self.x),math.ceil(self.y),math.ceil(self.z))
end

---creates a separate copy of this Vector3
---@return Vector3 copy a copy, with the same values, that is disconnected from its template
function Vector3:copy()
    if getmetatable(self) ~= metatable0 then error("self is not a Vector3") end

    return Vector3.new(self.x,self.y,self.z)
end

---turns this Vector3 into a Vector2
---@return Vector2 vec2 the same vector without z
---@see Vector2 Vector2 a 2 dimensional vector class
function Vector3:toVector2()
    return Vector2.new(self.x,self.y)
end

---turns this Vector3 into a table
---@return table vecTbl a table with `[1]` being x, `[2]` being y and `[3]` being z
function Vector3:totable()
    return {self.x,self.y,self.z}
end

function Vector3.getMetatable()
    return metatable0
end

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