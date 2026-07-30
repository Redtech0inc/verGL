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

function Collider:new3D(refPos,top,bottom)
    if not validateObj(refPos,Vector3.getMetatable()) then error("refPos is not a Vector3 object")
    elseif not validateObj(top,Vector3.getMetatable()) then error("top is not a Vector3 object")
    elseif not validateObj(bottom,Vector3.getMetatable()) then error("bottom is not a Vector3 object")
    end

    if top.x > bottom.x then error("top x is bigger than bottom x")
    elseif top.y > bottom.y then error("top y is bigger than bottom y")
    elseif top.z > bottom.z then error("top z is bigger than bottom z")
    end

    local obj = {}

    obj.refPos = refPos:copy()
    obj.top = top:copy()
    obj.bottom = bottom:copy()

    obj.refTop = obj.refPos+obj.top --calculate where the top would be in VerGL coords
    obj.refBottom = obj.refPos+obj.bottom --calculate where the bottom would be in VerGL coords

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Collider:new2D(refPos,top,bottom)
    if not validateObj(refPos,Vector2.getMetatable()) then error("refPos is not a Vector2 object")
    elseif not validateObj(top,Vector2.getMetatable()) then error("top is not a Vector2 object")
    elseif not validateObj(bottom,Vector2.getMetatable()) then error("bottom is not a Vector2 object")
    end

    if top.x > bottom.x then error("top x is bigger than bottom x")
    elseif top.y > bottom.y then error("top y is bigger than bottom y")
    end

    local obj = {}

    obj.refPos = Vector3:new(refPos.x,refPos.y,0)
    obj.top = Vector3:new(top.x,top.y,0)
    obj.bottom = Vector3:new(bottom.x,bottom.y,0)

    obj.refTop = obj.refPos+obj.top --calculate where the top would be in VerGL coords
    obj.refBottom = obj.refPos+obj.bottom --calculate where the bottom would be in VerGL coords

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Collider:setRefPos(pos)
    if type(pos) ~= "table" then error("vector is not an object")
    elseif type(pos.x) ~= "number" or type(pos.y) ~= "number" then error("vector.x and/or vector.y are not numbers")
    end

    if type(pos.z) == "number" then
        self.refPos = pos:copy()
    else
        self.refPos = Vector3:new(pos.x,pos.y,0)
    end

    self.refTop = self.refPos+self.top
    self.refBottom = self.refPos+self.bottom
end

function Collider:getRefPos()
    return self.refPos:copy()
end

function Collider:getTop()
    return self.top:copy()
end

function Collider:getBottom()
    return self.bottom:copy()
end

function Collider:getScreenTop()
    return self.refTop:copy()
end

function Collider:getScreenBottom()
    return self.refBottom:copy()
end

function Collider:isCollidingWithPoint(vector)
    if type(vector) ~= "table" then error("vector is not an object")
    elseif type(vector.x) ~= "number" or type(vector.y) ~= "number" then error("vector.x and/or vector.y are not numbers")
    end

    if
        self.refTop.x > vector.x or
        self.refTop.y > vector.y or
        self.refBottom.x < vector.x or
        self.refBottom.y < vector.y
    then
        return false --outside of bounding box
    end
    if type(vector.z) == "number" then
        if
            self.refTop.z > vector.z or
            self.refBottom.z < vector.z
        then
            return false
        end
    end
    return true --is inside of bounding box
end

function Collider:computeOverlap(collider)
    if not validateObj(collider,Collider) then error("provided collider cannot collide") end

    local colliderTop = collider:getScreenTop()
    local colliderBottom = collider:getScreenBottom()

    local overlapX = math.min(self.refBottom.x, colliderBottom.x) - math.max(self.refTop.x, colliderTop.x)
    local overlapY = math.min(self.refBottom.y, colliderBottom.y) - math.max(self.refTop.y, colliderTop.y)
    local overlapZ = math.min(self.refBottom.z, colliderBottom.z) - math.max(self.refTop.z, colliderTop.z)

    return Vector3:new(overlapX, overlapY, overlapZ)
end

function Collider:isCollidingWithCollider(collider)
    if not validateObj(collider,Collider) then error("given collider cannot collide") end

    local colliderTop = collider:getScreenTop()
    local colliderBottom = collider:getScreenBottom()
    --print(self.refTop,self.refBottom,colliderTop,colliderBottom)

    if
        self.refBottom.x < colliderTop.x or
        self.refBottom.y < colliderTop.y or
        self.refBottom.z < colliderTop.z or
        self.refTop.x > colliderBottom.x or
        self.refTop.y > colliderBottom.y or
        self.refTop.z > colliderBottom.z
    then
        return false --outside of bounding box
    end

    return true --is inside of bounding box
end

function Collider:__eq(other)
    if not validateObj(other,Collider) then return false end
    if self.top == other.top and self.bottom == other.bottom then
        return true
    end
    return false
end