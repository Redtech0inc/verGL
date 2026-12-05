--#include Vector2.lua
--#include Vector3.lua
--#include ../utils/Helpers.lua

Collider = {}
Collider.__index = Collider

--[[local function isValidCollider(col)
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
end]]

---this method creates a new 3D Collider
---@param refPos Vector3 this is the reference position and the origin of the collider
---@param top Vector3 this is the top pos in reference of the origin (must be above the bottom pos & can be negative)
---@param bottom Vector3 this is the bottom pos in reference of the origin (must be blow the top pos & can be negative)
---@return Collider colliderObj the finished collider object which is a box from top vector to bottom vector
---@example local refPos = Vector3.new(5,5,5)
---@example local topPos = Vector3.new(0,0,0) --at 5,5,5 in space
---@example local bottomPos = Vector3.new(2,2,2) --at 7,7,7 in space
---@example local col = Collider:new3D(refPos, topPos, bottomPos)
---@explanation in the example above we have a collider whose origin sits at 5,5,5.
---@explanation its top pos is 0,0,0 away from the origin so it's at 5,5,5
---@explanation its bottom pos is 2,2,2 away from the origin so it's at 7,7,7
---@explanation thus creating a collider box of size 3,3,3 (from 5,5,5 to 7,7,7)
---@see Vector3 Vector3 a 3 dimensional vector class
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
    return obj
end

--this method creates a new 2D Collider
---@param refPos Vector2 this is the reference position and the origin of the collider
---@param top Vector2 this is the top pos in reference of the origin (must be above the bottom pos & can be negative)
---@param bottom Vector2 this is the bottom pos in reference of the origin (must be blow the top pos & can be negative)
---@return Collider colliderObj the finished collider object which is a square from top vector to bottom vector sitting on Z:0
---@example local refPos = Vector3.new(5,5)
---@example local topPos = Vector3.new(0,0) --at 5,5 in space
---@example local bottomPos = Vector3.new(2,2) --at 7,7 in space
---@example local col = Collider:new3D(refPos, topPos, bottomPos)
---@explanation in the example above we have a collider whose origin sits at 5,5.
---@explanation its top pos is 0,0 away from the origin so it's at 5,5
---@explanation its bottom pos is 2,2 away from the origin so it's at 7,7
---@explanation thus creating a collider box of size 3,3 (from 5,5 to 7,7)
---@see Vector2 Vector2 a 2 dimensional vector class
function Collider:new2D(refPos,top,bottom)
    if not validateObj(refPos,Vector2.getMetatable()) then error("refPos is not a Vector2 object")
    elseif not validateObj(top,Vector2.getMetatable()) then error("top is not a Vector2 object")
    elseif not validateObj(bottom,Vector2.getMetatable()) then error("bottom is not a Vector2 object")
    end

    if top.x > bottom.x then error("top x is bigger than bottom x")
    elseif top.y > bottom.y then error("top y is bigger than bottom y")
    end

    local obj = {}

    obj.refPos = Vector3.new(refPos.x,refPos.y,0)
    obj.top = Vector3.new(top.x,top.y,0)
    obj.bottom = Vector3.new(bottom.x,bottom.y,0)

    obj.refTop = obj.refPos+obj.top --calculate where the top would be in VerGL coords
    obj.refBottom = obj.refPos+obj.bottom --calculate where the bottom would be in VerGL coords

    setmetatable(obj, self)
    return obj
end

---this method lets you set the ref pos which is used to reposition the Collider in space
---@param pos Vector2|Vector3 this is the new reference pos (origin of the Collider)
---@see Vector2 Vector2 a 2 dimensional vector class
---@see Vector3 Vector3 a 3 dimensional vector class
function Collider:setRefPos(pos)
    if type(pos) ~= "table" then error("vector is not an object")
    elseif type(pos.x) ~= "number" or type(pos.y) ~= "number" then error("vector.x and/or vector.y are not numbers")
    end

    if type(pos.z) == "number" then
        self.refPos = pos:copy()
    else
        self.refPos = Vector3.new(pos.x,pos.y,0)
    end

    self.refTop = self.refPos+self.top
    self.refBottom = self.refPos+self.bottom
end

---this retrieves the reference pos (origin)
---@return Vector3 refPos the origin of this the Collider
---@see Vector3 Vector3 a 3 dimensional vector class
function Collider:getRefPos()
    return self.refPos:copy()
end

---this retrieves the top in reference to the origin
---@return Vector3 refTop the top in reference to the colliders refPos
---@see Vector3 Vector3 a 3 dimensional vector class
function Collider:getRelativeTop()
    return self.top:copy()
end

---this retrieves the bottom in reference to the origin
---@return Vector3 refBottom the bottom in reference to the colliders refPos
---@see Vector3 Vector3 a 3 dimensional vector class
function Collider:getRelativeBottom()
    return self.bottom:copy()
end

---this retrieves the top
---@return Vector3 top the top vector of the collider
---@see Vector3 Vector3 a 3 dimensional vector class
function Collider:getTop()
    return self.refTop:copy()
end

---this retrieves the bottom
---@return Vector3 bottom the bottom vector of the collider
---@see Vector3 Vector3 a 3 dimensional vector class
function Collider:getBottom()
    return self.refBottom:copy()
end

---this method tells you if a point is inside the collision box
---@param vector Vector2|Vector3 the point you want to check for
---@return boolean isColliding is `true` if the point is inside of the colliders collision box
---@warn if the vector only has x and y then the colliders z is ignored
function Collider:isCollidingWithPoint(vector)
    if type(vector) ~= "table" then error("vector is not an object")
    elseif type(vector.x) ~= "number" or type(vector.y) ~= "number" then error("vector.x and/or vector.y is not a number")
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

---this method retrieves a 3 dimensional overlap
---@param collider Collider another Collider
---@return Vector3 overlap the overlap as a 3 dimensional vector
---@see Vector3 Vector3 a 3 dimensional vector class
function Collider:computeOverlap(collider)
    if not validateObj(collider,Collider) then error("provided collider cannot collide") end

    local colliderTop = collider:getTop()
    local colliderBottom = collider:getBottom()

    local overlapX = math.min(self.refBottom.x, colliderBottom.x) - math.max(self.refTop.x, colliderTop.x)
    local overlapY = math.min(self.refBottom.y, colliderBottom.y) - math.max(self.refTop.y, colliderTop.y)
    local overlapZ = math.min(self.refBottom.z, colliderBottom.z) - math.max(self.refTop.z, colliderTop.z)

    return Vector3.new(overlapX, overlapY, overlapZ)
end

---this method tells you if two colliders collide
---@param collider Collider this is the other collider object
---@return boolean isColliding `true` if both collision boxes overlap
function Collider:isCollidingWithCollider(collider)
    if not validateObj(collider,Collider) then error("given collider cannot collide") end

    local colliderTop = collider:getTop()
    local colliderBottom = collider:getBottom()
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

---this is a debug method that draws a box
---@param buffer VerGLBuffer|VerGLDepthBuffer|BufferObject the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)
---@param color number this is the color the box should be
---@see screen/VerGLBuffer VerGLBuffer this is a basic buffer class
---@see screen/VerGLDepthBuffer this is a depth buffer class
function Collider:renderBox(buffer, color)
    if type(buffer) ~= "table" then error("buffer is not an object")
    elseif type(buffer.blit) ~= "function" then error("buffer does not have a blit method")
    elseif type(buffer.getSize) ~= "function" then error("buffer does not have a getSize method")
    elseif type(color) ~= "number" then error("color is not a number")
    end

    local bufferWidth, bufferHeight = buffer:getSize()

    local width = self.bottom.x-self.top.x+1
    local height = self.bottom.y-self.top.y+1

    local realX, realY
    for i=1,width do
        realX = self.refTop.x+i
        if realX >= 1 and realX <= bufferWidth then

            for j=1,height do
                realY = self.refTop.y+j
                if realY >= 1 and realY <= bufferHeight then
                    buffer:blit(realX,realY,color,nil,nil)
                end
            end
        end
    end
end

---this is a debug method that draws a outline
---@param buffer VerGLBuffer|VerGLDepthBuffer|BufferObject the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)
---@param color number this is the color the outline should be
---@see screen/VerGLBuffer VerGLBuffer this is a basic buffer class
---@see screen/VerGLDepthBuffer this is a depth buffer class
function Collider:renderOutline(buffer,color)
    if type(buffer) ~= "table" then error("buffer is not an object")
    elseif type(buffer.blit) ~= "function" then error("buffer does not have a 'blit' method")
    elseif type(buffer.getHeight) ~= "function" then error("buffer does not have a 'getHeight' method")
    elseif type(color) ~= "number" then error("color is not a number")
    end

    local bufferHeight = buffer:getHeight()

    local width = self.bottom.x-self.top.x+1
    local height = self.bottom.y-self.top.y+1

    local realY

    for i=1,height do
        realY = self.refTop.y+i
        if realY >= 1 and realY <= bufferHeight then
            if i==1 or i==height then
                for j=1,width do
                    buffer:blit(self.refTop.x+j, realY, color)
                end
            else
                buffer:blit(self.refTop.x+1, realY, color)
                buffer:blit(self.refTop.x+width, realY, color)
            end
        end
    end
end

---this method serializes a Collider into json text
---@param isCompact boolean if `true` then the output will be as compact as possible
---@param indents number number of indents used for readable formatting when not compact
---@return string json this is the Collider serialized in json format
function Collider:toJson(isCompact,indents)
    local parser = JsonParser:new()

    parser:putValue("refPos",self.refPos:totable())
    parser:putValue("top",self.top:totable())
    parser:putValue("bottom",self.bottom:totable())

    return parser:toJson(isCompact,indents)
end

---this method reconstructs a Collider from json data
---@param jsonTbl table this is the unsterilized table from textutils.unserialiseJSON()
---@return Collider colliderObj this is the json data reconstructed into a Collider object
function Collider:fromJson(jsonTbl)
    if type(jsonTbl) ~= "table" then error("jsonTbl is not a table") end
    if type(jsonTbl.refPos) ~= "table" then jsonTbl.refPos = {0,0,0} end
    if type(jsonTbl.top) ~= "table" then jsonTbl.top = {0,0,0} end
    if type(jsonTbl.bottom) ~= "table" then jsonTbl.bottom = {0,0,0} end

    local refPos = Vector3.new(jsonTbl.refPos[1],jsonTbl.refPos[2],jsonTbl.refPos[3])
    local top = Vector3.new(jsonTbl.top[1],jsonTbl.top[2],jsonTbl.top[3])
    local bottom = Vector3.new(jsonTbl.bottom[1],jsonTbl.bottom[2],jsonTbl.bottom[3])

    return Collider:new3D(refPos,top,bottom)
end

function Collider:__eq(other)
    if not validateObj(other,Collider) then return false end
    if self.top == other.top and self.bottom == other.bottom then
        return true
    end
    return false
end