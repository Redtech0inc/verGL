--#include ColorMatrix.lua
--#include ../math/Vector2.lua
--#include ../math/CollisionShape.lua
--#include ../utils/JsonParser.lua
--#include ../utils/Helpers.lua

Sprite = {}
Sprite.__index = Sprite

local spriteId = 0

---This method creates a new sprite object
---@param pos Vector2|nil this is the position of the sprite in VerGL coords, defaults to 0,0 if not provided
---@param img ColorMatrix|nil this is it's image, defaults to empty if not provided
---@return Sprite spriteObj the resulting Sprite object
---@see ../math/Vector2 Vector2 a 2 dimensional vector class
---@see ColorMatrix ColorMatrix an image class
function Sprite:new(pos, img)
    local obj = {}

    if not pos then
        obj.pos = Vector2.new(0,0)
    elseif getmetatable(pos) ~= Vector2.getMetatable() then
        obj.pos = Vector2.new(0,0)
    else obj.pos = pos:floor() end

    if not img then
        obj.img = ColorMatrix:new0()
    elseif getmetatable(img) ~= ColorMatrix then
        obj.img = ColorMatrix:new0()
    else obj.img = img end

    obj.id = spriteId --identifier to be able to find the object
    obj.type = "sprite"

    obj.nativeCollision = CollisionShape:new()
    obj.renderCollision = false
    obj.boxOrOutline = false
    obj.collisionColors = {colors.red,colors.green,colors.blue}

    spriteId = spriteId + 1

    setmetatable(obj, self)
    return obj
end

---retrieves the position of this Sprite object
---@return Vector2 pos the position the Sprite has in VerGL coords
---@see ../math/Vector2 Vector2 a 2 dimensional vector class
function Sprite:getPos()
    return self.pos:copy()
end

---sets the position of this Sprite object
---@param pos Vector2 the new position of the Sprite in VerGL coords
---@warn this will throw an error if not provided with a Vector2 object
---@see ../math/Vector2 Vector2 a 2 dimensional vector class
function Sprite:setPos(pos)
    if not pos then error("given position is nil")
    elseif getmetatable(pos) ~= Vector2.getMetatable() then error("given position is not a instance of Vector2")
    end
    self.pos = pos:floor()
    self.nativeCollision:setPos(self.pos)
end

---retrieves the image of this Sprite
---@return ColorMatrix img the ColorMatrix class which this Sprite displays
---@see ColorMatrix ColorMatrix an image class
function Sprite:getImg()
    return self.img
end

---sets the image of this Sprite
---@param img ColorMatrix the new image of the Sprite
---@warn this will throw an error if not provided with a ColorMatrix object
---@see ColorMatrix ColorMatrix an image class
function Sprite:setImg(img)
    if not img then error("parsed image is nil")
    elseif getmetatable(img) ~= ColorMatrix then error("parsed image is not a ColorMatrix") end

    self.img = img
end

--load/save sys

---sets the image from a nfp file
---@param src string the absolute path of the nfp
---@param matrixWidth number the width of the image (will be increased if needed)
---@param matrixHeight number the height of the image (will be increased if needed)
function Sprite:loadImg(src, matrixWidth, matrixHeight)
    self.img = ColorMatrix:loadImg(src, matrixWidth, matrixHeight)
end

---turns this Sprite into a Json string
---@param isCompact boolean if `true` will compact the json string into 1 line
---@param indents number the number of tabs the json should have, will default to 1(normal) if not provided
---@return string json the json version of this Sprite
---@see #Sprite:fromJson Sprite:fromJson turns a json table into a Sprite object
function Sprite:toJson(isCompact,indents)
    local parser = JsonParser:new()

    parser:putValue("pos",self.pos:totable())
    parser:putValue("img",self.img)
    parser:putValue("collisionShape",self.nativeCollision)

    return parser:toJson(isCompact,indents)
end

---turns a table into a Sprite
---@param jsonTbl table the table retrieved from `textutils.unserialiseJSON` (unsterilized version of Sprite:toJson)
---@return Sprite spriteObj the encoded Sprite object
---@see #Sprite:toJson Sprite:toJson turns Sprites into a json string
function Sprite:fromJson(jsonTbl) 
    if type(jsonTbl) ~= "table" then error("jsonTbl is not a table") end
    if type(jsonTbl.pos) ~= "table" then jsonTbl.pos = {0,0} end
    if type(jsonTbl.img) ~= "table" then
        jsonTbl.img = {
            width = 0,
            height = 0,
            mtx = {}
        }
    end
    if type(jsonTbl.collisionShape) ~= "table" then jsonTbl.collisionShape = {} end

    local pos = Vector2.new(jsonTbl.pos[1],jsonTbl.pos[2])
    local img = ColorMatrix:fromJson(jsonTbl.img)
    local collisionShape = CollisionShape:fromJson(jsonTbl.collisionShape)

    local sprite = Sprite:new(pos,img)
    sprite:setNativeCollisionShape(collisionShape)
    return sprite
end

---retrieves the collision of this Sprite
---@return CollisionShape shape the internal CollisionShape
---@see ../math/CollisionShape CollisionShape a class to combine Colliders
function Sprite:getNativeCollisionShape()
    return self.nativeCollision
end

---sets the internal CollisionShape of this Sprite
---@param shape CollisionShape the new internal CollisionShape
---@warn will throw an error if not provided with a CollisionShape
---@see ../math/CollisionShape CollisionShape a class to combine Colliders
function Sprite:setNativeCollisionShape(shape)
    if not validateObj(shape,CollisionShape) then error("shape is not a CollisionShape object") end
    self.nativeCollision = shape
end

---adds a collider into the internal CollisionShape
---@param top Vector2 the top position of this Collider in VerGL coords
---@param bottom Vector2 the bottom position of this Collider in VerGL coords
---@return number index the index of the added collider
---@see ../math/Vector2 Vector2 a 2 dimensional vector class
---@see ../math/Collider Collider an AABB Collider class
function Sprite:addCollider(top,bottom)
    return self.nativeCollision:addCollider(Collider:new2D(self.pos,top,bottom))
end

---removes a collider from the internal CollisionShape
---@param index number the index of the Collider you want to remove
---@see #Sprite:addCollider Sprite:addCollider adds a collider and returns its index
function Sprite:removeCollider(index)
    return self.nativeCollision:removeCollider(index)
end

---computes if this Sprite collides with a point
---@param vector Vector2 the point you want to check for
---@return boolean isColliding `true` if the point is inside of this Sprite's CollisionShape
---@see ../math/Collider Collider an AABB Collider class
function Sprite:isCollidingWithPoint(vector)
    return self.nativeCollision:isCollidingWithPoint(vector)
end

---this method tells you if a Collider collides with this Sprite
---@param collider Collider the Collider object
---@return boolean isColliding `true` if both collision boxes overlap
---@see ../math/Collider Collider an AABB Collider class
function Sprite:isCollidingWithCollider(collider)
    return self.nativeCollision:isCollidingWithCollider(collider)
end

---this method tells you if a CollisionShape collides with this Sprite
---@param shape CollisionShape the CollisionShape you want to check for
---@return boolean isColliding `true` if both collisionShapes overlap
---@see ../math/CollisionShape CollisionShape a class to combine Colliders
function Sprite:isCollidingWithCollisionShape(shape)
    return self.nativeCollision:isCollidingWithCollisionShape(shape)
end

---this method tells you if a CollisionShape collides with this Sprite
---@param collidingObj table a object with collision
---@return boolean isColliding `true` if both collisionShapes overlap
---@warn will throw and error if the given object is not a table or doesn't have a getNativeCollisionShape method that returns a CollisionShape object
function Sprite:isCollidingWithObject(collidingObj)
    if type(collidingObj) ~= "table" then error("collidingObj is not a object")
    elseif type(collidingObj.getNativeCollisionShape) ~= "function" then error("collidingObj does not have a native collision shape")
    end

    local shape = collidingObj:getNativeCollisionShape()
    if not validateObj(shape,CollisionShape) then error("collidingObj does not return a CollisionShape from getNativeCollisionShape") end

    return self:isCollidingWithCollisionShape(shape)
end

---this method will make the internal CollisionShape render to screen
---@param renderCollision boolean if `true` will make its Colliders show when rendering
---@param renderOutline boolean if `true` will only render the outline of each Collider, renders a square over the collider by default
---@param color number|table the color(s) of the collider, will use next color in table for each Collider if given a table (can be any length)
---@warn color has to be a color value other wise will throw
function Sprite:renderNativeCollision(renderCollision,renderOutline,color)
    self.renderCollision = renderCollision
    self.boxOrOutline = renderOutline
    if type(color) == "table" then self.collisionColors = color
    elseif type(color) == "number" then self.collisionColors = {color}
    end
end

---will render this Sprite
---@param buffer VerGLBuffer|VerGLDepthBuffer|BufferObject the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)
---@warn will throw if provided buffer doesn't have a blit method
---@see ../screen/VerGLBuffer VerGLBuffer the default screen buffer of VerGL
---@see ../screen/VerGLDepthBuffer VerGLDepthBuffer VerGL's default 3D screen buffer
---@see ../screen/VerGLWindow VerGLWindow VerGL's window class
function Sprite:blitToBuffer(buffer)
    local width, height = buffer:getSize()

    local imgWidth, imgHeight = self.img:getSize()
    local img = self.img:getMatrix()

    local realX, realY, pixel
    for i = 1,imgWidth do

        realX = self.pos.x+i
        --check if the real x coord is even visible and that the image even has a column for this coord
        if realX > width then break
        elseif realX > 0 and type(img[i]) == "table" then

            for j = 1,imgHeight do

                realY = self.pos.y+j
                --check if the real y coord is even visible
                if realY > height then break
                elseif realY > 0 then

                    --make sure that only parts that have a pixel color get overridden
                    pixel = img[i][j]
                    if type(pixel) == "number" then
                        buffer:blit(realX,realY,pixel,nil," ") --set background color for the pixel at the right x and y
                    end
                end
            end
        end
    end

    --render the native collision shape if told to
    if self.renderCollision then
        if self.boxOrOutline then
            self.nativeCollision:renderOutlines(buffer,self.collisionColors)
        else
            self.nativeCollision:renderBoxes(buffer,self.collisionColors)
        end
    end
end

function Sprite:__eq(other)
    if getmetatable(other) ~= Sprite then return false end
    return (self.id == other.id) and (other.type == "sprite")
end