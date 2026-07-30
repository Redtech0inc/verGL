local mountPath = shell.getRunningProgram()
local pathDiv = string.find(mountPath,"/",nil,true)
if pathDiv == nil then
    require("VerGL/Collider")
else
    mountPath = string.sub(mountPath,1,pathDiv)
    if mountPath == "rom/" then mountPath = "" end
    require(mountPath.."VerGL/Collider")
end

CollisionShape = {}
CollisionShape.__index = CollisionShape

local function validateCollider(col)
    if not col then return false 
    elseif type(col) ~= "table" then return false
    elseif type(col.isCollidingWithPoint) ~= "function" then return false
    elseif type(col.isCollidingWithCollider) ~= "function" then return false
    end
    return true
end

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

function CollisionShape:new()
    local obj = {}

    obj.colliders = {}

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function CollisionShape:addCollider(collider)
    if not validateObj(collider,Collider) then error("parsed object is not a valid collider") end

    table.insert(self.colliders,collider)
    return #self.colliders
end

function CollisionShape:removeCollider(index)
    if index > #self.colliders then return false
    elseif table.remove(self.colliders,index) then return true
    end

    return false
end

function CollisionShape:clear()
    self.colliders = {}
end

function CollisionShape:setPos(pos)
    for i=1,#self.colliders do
        self.colliders[i]:setRefPos(pos)
    end
end

function CollisionShape:isCollidingWithPoint(vector)
    local output
    for i=1,#self.colliders do
        output = self.colliders[i]:isCollidingWithPoint(vector)
        if output then return true end
    end
    return false
end

function CollisionShape:isCollidingWithCollider(collider)
    local output
    for i=1,#self.colliders do
        output = self.colliders[i]:isCollidingWithCollider(collider)
        if output then return true end
    end
    return false
end

function CollisionShape:isCollidingWithCollisionShape(shape)
    if not validateObj(shape,CollisionShape) then error("shape is not a CollisionShape object") end

    local output
    for i=1,#self.colliders do
        output = shape:isCollidingWithCollider(self.colliders[i])
        if output then return true end
    end
    return false
end