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
end

function CollisionShape:new()
    local obj = {}

    obj.colliders = {}

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function CollisionShape:addCollider(collider)
    if not validateCollider(collider) then error("parsed object is not a valid collider") end

    table.insert(self.colliders,collider)
    return #self.colliders
end

function CollisionShape:removeCollider(index)
    if index > #self.colliders then return false
    elseif table.remove(self.colliders,index) then return true
    end

    return false
end