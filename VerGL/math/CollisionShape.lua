--#include Collider.lua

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

local function reCalcMinIndex(tbl,min,len)
    for i=min,len do
        if tbl[i] then
            return i
        end
    end
    return -1
end

---creates a new Collision Shape
---@return CollisionShape shape an empty CollisionShape
function CollisionShape:new()
    local obj = {}

    obj.colliders = {}
    obj.len = 0
    obj.min = 1

    setmetatable(obj, self)
    return obj
end

---adds a Collider into the shape
---@param collider Collider the collider you want to add to this shape
---@return number index the index of this collider in the CollisionShape
---@see Collider Collider an AABB Collider class
function CollisionShape:addCollider(collider)
    if not validateObj(collider,Collider) then error("parsed object is not a valid collider") end

    self.len = self.len + 1
    self.colliders[self.len] = collider
    return self.len
end

---removes a Collider in this CollisionShape
---@param index number the index of the Collider you want to remove
---@return boolean removed `true` if removed successfully
function CollisionShape:removeCollider(index)
    if index > self.len or index < self.min then return false
    end

    self.colliders[index] = nil

    self.min = reCalcMinIndex(self.colliders, self.min, self.len)
    if self.min == -1 then self:clear() end -- colliders is empty so we reset the whole thing

    return true
end

---resets this CollisionShape back to an empty state
function CollisionShape:clear()
    self.colliders = {}
    self.len = 0
    self.min = 1
end

---sets the reference position of all Colliders in this CollisionShape
---@param pos Vector2|Vector3 the new reference position of all Colliders in this CollisionShape
---@see Vector2 Vector2 a 2 dimensional vector class
---@see Vector3 Vector3 a 3 dimensional vector class
function CollisionShape:setPos(pos)
    for i=self.min,self.len do
        if self.colliders[i] then
            self.colliders[i]:setRefPos(pos)
        end
    end
end

---lets you know if a point is inside of this CollisionShape
---@param vector Vector2|Vector3 the point you want to check for
---@return boolean collides `true` if any Collider inside of this CollisionShape collides with the point
---@see Vector2 Vector2 a 2 dimensional vector class
---@see Vector3 Vector3 a 3 dimensional vector class
function CollisionShape:isCollidingWithPoint(vector)
    local output
    for i=self.min,self.len do
        if self.colliders[i] then
            output = self.colliders[i]:isCollidingWithPoint(vector)
            if output then return true end
        end
    end
    return false
end

---lets you know if a Collider is inside of this CollisionShape collides with a Collider
---@param collider Collider the Collider you want to check for
---@return boolean collides `true` if any Collider inside of this CollisionShape collides with the given Collider
---@see Collider Collider an AABB Collider class
function CollisionShape:isCollidingWithCollider(collider)
    local output
    for i=self.min,self.len do
        if self.colliders[i] then
            output = self.colliders[i]:isCollidingWithCollider(collider)
            if output then return true end
        end
    end
    return false
end

---lets you know if a Collider is colliding with this CollisionShape
---@param shape CollisionShape the CollisionShape you want to check for
---@return boolean collides `true` if any Collider inside of this CollisionShape collides with the any Collider inside of the other CollisionShape
function CollisionShape:isCollidingWithCollisionShape(shape)
    if not validateObj(shape,CollisionShape) then error("shape is not a CollisionShape object") end

    local output
    for i=self.min,self.len do
        if self.colliders[i] then
            output = shape:isCollidingWithCollider(self.colliders[i])
            if output then return true end
        end
    end
    return false
end

---renders a filled square over the Collider's area
---@param buffer VerGLBuffer|VerGLDepthBuffer|BufferObject the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)
---@param color number|table the color(s) of the squares, will use next color in table for each square if given a table (can be any length)
function CollisionShape:renderBoxes(buffer,color)
    if type(color) == "number" then color = {color}
    elseif type(color) ~= "table" then error("argument 'color' must be a color value or table of color values")
    elseif #color == 0 then error("color value table must have at least one element")
    end

    local currentColorIndex = 1
    local currentColor

    for i=self.min,self.len do
        if self.colliders[i] then

            currentColor = color[currentColorIndex]
            if type(currentColor) ~= "number" then error("currentColor is not a number") end

            self.colliders[i]:renderBox(buffer,currentColor)

            if currentColorIndex == #color then currentColorIndex = 1
            else currentColorIndex = currentColorIndex + 1 end
        end
    end
end

---renders a square over the Collider's area only showing its outlines
---@param buffer VerGLBuffer|VerGLDepthBuffer|BufferObject the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)
---@param color number|table the color(s) of the outlines, will use next color in table for each square if given a table (can be any length)
function CollisionShape:renderOutlines(buffer,color)
    if type(color) == "number" then color = {color}
    elseif type(color) ~= "table" then error("argument 'color' must be a color value or table of color values")
    elseif #color == 0 then error("color value table must have at least one element")
    end

    local currentColorIndex = 1
    local currentColor

    for i=self.min,self.len do
        if self.colliders[i] then

            currentColor = color[currentColorIndex]
            if type(currentColor) ~= "number" then error("element "..currentColorIndex.." of color table is not a number") end

            self.colliders[i]:renderOutline(buffer,currentColor)

            if currentColorIndex == #color then currentColorIndex = 1
            else currentColorIndex = currentColorIndex + 1 end
        end
    end
end

---turns this CollisionShape into a formatted json string
---@param isCompact boolean if true will compact the string into one line
---@param indents number amount of tabs used for formatting (only works if not compact)
---@return string json the json version of this CollisionShape
function CollisionShape:toJson(isCompact,indents)
    return JsonArray:new(self.colliders):toJson(isCompact,indents)
end

---turns a json table into a CollisionShape
---@param jsonTbl table the table retrieved from `textutils.unserialiseJSON` (unsterilized version of CollisionShape:toJson)
---@return CollisionShape shapeObj the encoded CollisionShape
function CollisionShape:fromJson(jsonTbl)
    if type(jsonTbl) ~= "table" then error("jsonTbl is not a table") end

    local shape = CollisionShape:new()
    local collider
    for i=1,#jsonTbl do
        collider = jsonTbl[i]
        shape:addCollider(Collider:fromJson(collider))
    end

    return shape
end