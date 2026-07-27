local mountPath = shell.getRunningProgram()
local pathDiv = string.find(mountPath,"/",nil,true)
if pathDiv == nil then
    require("VerGL/Vector2")
    require("VerGL/Vector3")
else
    mountPath = string.sub(mountPath,1,pathDiv)
    if mountPath == "rom/" then mountPath = "" end
    require(mountPath.."VerGL/Vector2")
    require(mountPath.."VerGL/Vector3")
end

Collider = {}
Collider.__index = Collider

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

local function isValidCollider(col)
    if type(col) ~= "table" then return false
    elseif type(col.top) ~= "table" then return false
    elseif type(col.top.x) ~= "number" or type(col.top.y) ~= "number" or type(col.top.z) ~= "number" then return false
    elseif type(col.bottom) ~= "table" then return false
    elseif type(col.bottom.x) ~= "number" or type(col.bottom.y) ~= "number" or type(col.bottom.z) ~= "number" then return false
    elseif col.top.x > col.bottom.x then return false
    elseif col.top.y > col.bottom.y then return false
    elseif col.top.z > col.bottom.z then return false
    end
    return true
end

function Collider:new3D(top,bottom)
    --TODO: make a custom Vector3 to complete lua's default vector's math
    --[[if not validateObj(top,Vector2.getMetatable()) then error("vec0 is not a Vector2 object")
    elseif not validateObj(bottom,Vector2.getMetatable()) then error("vec1 is not a Vector2 object")
    end]]

    if top.x > bottom.x then error("top x is bigger than bottom x")
    elseif top.y > bottom.y then error("top y is bigger than bottom y")
    elseif top.z > bottom.z then error("top z is bigger than bottom z")
    end

    local obj = {}

    obj.top = top
    obj.bottom = bottom

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Collider:new2D(top,bottom)
    if not validateObj(top,Vector2.getMetatable()) then error("vec0 is not a Vector2 object")
    elseif not validateObj(bottom,Vector2.getMetatable()) then error("vec1 is not a Vector2 object")
    end

    if top.x > bottom.x then error("top x is bigger than bottom x")
    elseif top.y > bottom.y then error("top y is bigger than bottom y")
    end

    local obj = {}

    obj.top = Vector3:new(top.x,top.y,0)
    obj.bottom = Vector3:new(bottom.x,bottom.y,0)

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Collider:isCollidingWithPoint(vector)
    --TODO: make a custom Vector3 to complete lua's default vector's math
    --if not validateObj(vector,Vector2.getMetatable()) then error("vector is not a Vector2 object") end
    if
        self.top.x > vector.x or
        self.top.y > vector.y or
        self.bottom.x < vector.x or
        self.bottom.y < vector.y
    then
        return false --outside of bounding box
    end
    if type(vector.z) == "number" then
        if
            self.top.z > vector.z or
            self.bottom.z < vector.z
        then
            return false
        end
    end
    return true --is inside of bounding box
end

--TODO: need that custom Vector3 for this method
--[[function Collider2D:computeOverlap(collider)
    if isValidCollider(collider) then
        local overlapX = math.min(self.bottom.x, collider.bottom.x) - math.max(self.top.x, collider.top.x)
        local overlapY = math.min(self.bottom.y, collider.bottom.y) - math.max(self.top.y, collider.top.y)

        return Vector3:new(overlapX, overlapY, 0)
    elseif isValidColliderExtension(collider) then
        local overlapX = math.min(self.bottom.x, collider.bottom.x) - math.max(self.top.x, collider.top.x)
        local overlapY = math.min(self.bottom.y, collider.bottom.y) - math.max(self.top.y, collider.top.y)
        local overlapZ = math.min(self.bottom.z, collider.bottom.z) - math.max(self.top.z, collider.top.z)

        return Vector3:new(overlapX, overlapY, overlapZ)
    else
        error("provided collider cannot collide in 2D or 3D")
    end
end]]

function Collider:isCollidingWithCollider(collider)
    if not isValidCollider(collider) then error("given collider cannot collider in 2D or 3D") end
    if
        self.bottom.x < collider.top.x or
        self.bottom.y < collider.top.y or
        self.bottom.z < collider.top.z or
        self.top.x > collider.bottom.x or
        self.top.y > collider.bottom.y or
        self.top.z > collider.bottom.z
    then
        return false --outside of bounding box
    end

    return true --is inside of bounding box
end

function Collider:__eq(other)
    if not isValidCollider(other) then return false end
    if self.top == other.top and self.bottom == other.bottom then
        return true
    end
    return false
end