--#include ../math/Vector2.lua
--#include ../math/CollisionShape.lua
--#include ../utils/JsonParser.lua
--#include ../utils/Helpers.lua

Text = {}
Text.__index = Text

local textId = 0

local TOKEN_TEXT     = 0
local TOKEN_FG       = 1
local TOKEN_BG       = 2
local TOKEN_RESET_FG = 3
local TOKEN_RESET_BG = 4
local TOKEN_NEWLINE  = 5

local function parseText(text)

    local tokens = {}
    local buffer = ""

    local function flushBuffer()
        if #buffer > 0 then
            table.insert(tokens,{TOKEN_TEXT,buffer})
            buffer = ""
        end
    end

    local i = 1

    while i <= #text do

        local c = text:sub(i,i)

        if c == "\n" then
            flushBuffer()
            table.insert(tokens,{TOKEN_NEWLINE})
        elseif c == "$" or c == "&" then

            local nextChar = text:sub(i+1,i+1)
            local color = getColor(nextChar)

            if color then
                flushBuffer()

                if c == "$" then
                    if nextChar == "r" then table.insert(tokens,{TOKEN_RESET_FG})
                    else table.insert(tokens,{TOKEN_FG,color})
                    end
                else
                    if nextChar == "r" then table.insert(tokens,{TOKEN_RESET_BG})
                    else table.insert(tokens,{TOKEN_BG,color})
                    end
                end

                i = i + 1

            else
                buffer = buffer .. c
            end

        else
            buffer = buffer .. c
        end

        i=i+1
    end

    flushBuffer()

    return tokens
end

local function wrapTokens(tokens,width)
    local lines = {}
    local line = {}
    local lineWidth = 0
    local active = {}

    local function newLine()
        table.insert(lines,line)

        line = {}
        lineWidth = 0

        -- restore active formatting
        for _,token in ipairs(active) do
            table.insert(line,token)
        end
    end

    local function addToken(token)
        table.insert(line,token)
    end

    for _,token in ipairs(tokens) do

        if token[1] == TOKEN_FG or token[1] == TOKEN_BG then
            addToken(token)
            table.insert(active,token)

        elseif token[1] == TOKEN_RESET_FG then
            addToken(token)

            for i=#active,1,-1 do
                if active[i][1] == TOKEN_FG then
                    table.remove(active,i)
                end
            end

        elseif token[1] == TOKEN_RESET_BG then
            addToken(token)

            for i=#active,1,-1 do
                if active[i][1] == TOKEN_BG then
                    table.remove(active,i)
                end
            end
        elseif token[1] == TOKEN_NEWLINE then
            newLine()

        elseif token[1] == TOKEN_TEXT then
            local text = token[2]

            -- keep spaces attached to words
            for part in text:gmatch("%s*%S+%s*") do

                local partLength = #part

                -- split words longer than the available width
                while partLength > width do

                    local chunk = part:sub(1,width-lineWidth)

                    if #chunk > 0 then
                        addToken({TOKEN_TEXT,chunk})
                    end

                    part = part:sub(#chunk+1)

                    newLine()

                    partLength = #part
                end


                if #part > 0 then
                    -- move whole word to next line if needed
                    if lineWidth + partLength > width then
                        newLine()
                    end

                    addToken({TOKEN_TEXT,part})
                    lineWidth = lineWidth + partLength
                end
            end
        end
    end

    if #line > 0 then
        table.insert(lines,line)
    end

    return lines
end

---creates a new text object
---@param pos Vector2 the position of this text on screen in VerGL coords, defaults to 0,0 if not provided
---@param text string the string this Text should display
---@param wrapped boolean if `true` will adjust to screen size via smart wrapping
---@param maxWidth number the width this text will wrap to (only if `wrapped` is `true`)
---@return Text textObj the resulting Text object
---@see ../math/Vector2 Vector2 a 2 dimensional vector class
function Text:new(pos,text,wrapped,maxWidth)
    local obj = {}

    if not pos then
        obj.pos = Vector2.new(0,0)
    elseif getmetatable(pos) ~= Vector2.getMetatable() then
        obj.pos = Vector2.new(0,0)
    else obj.pos = pos:floor() end

    obj.text = tostring(text)

    obj.wrapped = wrapped

    obj.maxWidth = maxWidth

    if type(self.maxWidth) == "number" then
        if obj.maxWidth < 3 then obj.maxWidth = 3 end
    end

    obj.wrappedText = nil

    obj.id = textId --identifier to be able to find the object
    obj.type = "text"

    obj.nativeCollision = CollisionShape:new()
    obj.renderCollision = false
    obj.boxOrOutline = false
    obj.collisionColors = {colors.red,colors.green,colors.blue}

    textId = textId + 1

    setmetatable(obj, self)
    return obj
end

---retrieves the position of this Text object
---@return Vector2 pos the position the Text has in VerGL coords
---@see ../math/Vector2 Vector2 a 2 dimensional vector class
function Text:getPos()
    return self.pos:copy()
end

---sets the position of this Text object
---@param pos Vector2 the new position of the Text in VerGL coords
---@warn this will throw an error if not provided with a Vector2 object
---@see ../math/Vector2 Vector2 a 2 dimensional vector class
function Text:setPos(pos)
    if not pos then error("given position is nil")
    elseif getmetatable(pos) ~= Vector2.getMetatable() then error("given position is not a instance of Vector2")
    end
    self.pos = pos:floor()
    self.nativeCollision:setPos(self.pos)

    self.wrappedText = nil
end

---retrieves the string stored inside of this Text object
---@return string text the raw text of this Text object
function Text:getText()
    return self.text
end

---sets the string this Text object displays
---@param text string the raw string that this Text object should display
function Text:setText(text)
    local text = tostring(text)
    if self.text == text then return end

    self.text = text

    self.wrappedText = nil --invalidate cache
end

--todo: fix this
--[[function Text:getWrappedText(width)
    local output
    if self.wrapped then
        output = wrapText(self.text, self.pos.x+1,width)
    else
        output = self.wrappedText --in this case the text is already wrapped as 1 line
    end
    return output
end]]

---tells you if the Text is wrapped or not
---@return boolean isWrapped `true` if the Text object has smart wrapping enabled
function Text:isWrapped()
    return self.wrapped
end

---lets you set if the Text should wrap
---@param wrapped boolean if `true`will make the Text utilize smart wrapping to wrap to a certain width
function Text:setWrapped(wrapped)
    self.wrapped = wrapped
end

---turns this Text object into a formatted json string
---@param isCompact boolean if true will compact the string into one line
---@param indents number amount of tabs used for formatting (only works if not compact)
---@return string json the json version of this Text object
function Text:toJson(isCompact,indents)
    local parser = JsonParser:new()

    parser:putValue("pos",self.pos:totable())
    parser:putValue("text",self.text) --can technically be defined as anything
    parser:putValue("wrapped",toboolean(self.wrapped)) --can be anything
    parser:putValue("maxWidth",self.maxWidth) --optional
    parser:putValue("collisionShape",self.nativeCollision)

    return parser:toJson(isCompact,indents)
end

---turns a json table into a Text object
---@param jsonTbl table the table retrieved from `textutils.unserialiseJSON` (unsterilized version of Text:toJson)
---@return Text textObj the encoded Text object 
function Text:fromJson(jsonTbl)
    if type(jsonTbl) ~= "table" then error("jsonTbl is not a table") end
    if type(jsonTbl.pos) ~= "table" then jsonTbl.pos = {0,0} end
    if type(jsonTbl.collisionShape) ~= "table" then jsonTbl.collisionShape = {} end

    local pos = Vector2.new(jsonTbl.pos[1],jsonTbl.pos[2])
    local shape = CollisionShape:fromJson(jsonTbl.collisionShape)

    local text = Text:new(pos,jsonTbl.text,jsonTbl.wrapped,jsonTbl.maxWidth)
    text:setNativeCollisionShape(shape)
    return text
end

---retrieves the collision of this Text object
---@return CollisionShape shape the internal CollisionShape
---@see ../math/CollisionShape CollisionShape a class to combine Colliders
function Text:getNativeCollisionShape()
    return self.nativeCollision
end

---sets the internal CollisionShape of this Text object
---@param shape CollisionShape the new internal CollisionShape
---@warn will throw an error if not provided with a CollisionShape
---@see ../math/CollisionShape CollisionShape a class to combine Colliders
function Text:setNativeCollisionShape(shape)
    if not validateObj(shape,CollisionShape) then error("shape is not a CollisionShape object") end
    self.nativeCollision = shape
end

---adds a collider into the internal CollisionShape
---@param top Vector2 the top position of this Collider in VerGL coords
---@param bottom Vector2 the bottom position of this Collider in VerGL coords
---@return number index the index of the added collider
---@see ../math/Vector2 Vector2 a 2 dimensional vector class
---@see ../math/Collider Collider an AABB Collider class
function Text:addCollider(top,bottom)
    return self.nativeCollision:addCollider(Collider:new2D(self.pos,top,bottom))
end

---removes a collider from the internal CollisionShape
---@param index number the index of the Collider you want to remove
---@see #Text:addCollider Text:addCollider adds a collider and returns its index
function Text:removeCollider(index)
    return self.nativeCollision:removeCollider(index)
end

---computes if this Text object collides with a point
---@param vector Vector2 the point you want to check for
---@return boolean isColliding `true` if the point is inside of this Text object's CollisionShape
---@see ../math/Collider Collider an AABB Collider class
function Text:isCollidingWithPoint(vector)
    return self.nativeCollision:isCollidingWithPoint(vector)
end

---this method tells you if a Collider collides with this Text object
---@param collider Collider the Collider object
---@return boolean isColliding `true` if both collision boxes overlap
---@see ../math/Collider Collider an AABB Collider class
function Text:isCollidingWithCollider(collider)
    return self.nativeCollision:isCollidingWithCollider(collider)
end

---this method tells you if a CollisionShape collides with this Text object
---@param shape CollisionShape the CollisionShape you want to check for
---@return boolean isColliding `true` if both collisionShapes overlap
---@see ../math/CollisionShape CollisionShape a class to combine Colliders
function Text:isCollidingWithCollisionShape(shape)
    return self.nativeCollision:isCollidingWithCollisionShape(shape)
end

---this method tells you if a CollisionShape collides with this Text object
---@param collidingObj table a object with collision
---@return boolean isColliding `true` if both collisionShapes overlap
---@warn will throw and error if the given object is not a table or doesn't have a getNativeCollisionShape method that returns a CollisionShape object
function Text:isCollidingWithObject(collidingObj)
    if type(collidingObj) ~= "table" then error("collidingObj is not a object")
    elseif type(collidingObj.getNativeCollisionShape) ~= "function" then error("collidingObj does not have a native collision shape")
    end

    local shape = collidingObj:getNativeCollisionShape()
    if not validateObj(shape,CollisionShape) then error("collidingObj does not return a CollisionShape from getNativeCollisionShape") end

    return self.nativeCollision:isCollidingWithCollisionShape(shape)
end

---this method will make the internal CollisionShape render to screen
---@param renderCollision boolean if `true` will make its Colliders show when rendering
---@param renderOutline boolean if `true` will only render the outline of each Collider, renders a square over the collider by default
---@param color number|table the color(s) of the collider, will use next color in table for each Collider if given a table (can be any length)
---@warn color has to be a or consist of color value(s) other wise will throw
function Text:renderNativeCollision(renderCollision,renderOutline,color)
    self.renderCollision = renderCollision
    self.boxOrOutline = renderOutline
    if type(color) == "table" then self.collisionColors = color
    elseif type(color) == "number" then self.collisionColors = {color}
    end
end

---will render this Text object
---@param buffer VerGLBuffer|VerGLDepthBuffer|BufferObject the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)
---@warn will throw if provided buffer doesn't have a blit method
---@see ../screen/VerGLBuffer VerGLBuffer the default screen buffer of VerGL
---@see ../screen/VerGLDepthBuffer VerGLDepthBuffer VerGL's default 3D screen buffer
---@see ../screen/VerGLWindow VerGLWindow VerGL's window class
function Text:blitToBuffer(buffer)
    local width,height = buffer:getSize()

    -- account for text position
    local usedWidth = width - self.pos.x

    if type(self.maxWidth) == "number" and self.maxWidth < usedWidth then
        usedWidth = self.maxWidth
    end

    if usedWidth < 1 then return end

    if not self.wrappedText then
        local tokens = parseText(self.text)

        if self.wrapped then
            self.wrappedText = wrapTokens(tokens, usedWidth)
        else
            self.wrappedText = {tokens}
        end
    end

    local y=self.pos.y+1

    for _,line in ipairs(self.wrappedText) do

        if y > height then
            break
        end

        local x=self.pos.x+1
        local fg=nil
        local bg=nil

        for _,token in ipairs(line) do
            if token[1]==TOKEN_TEXT then

                local str=token[2]

                for i=1,#str do
                    if x > width then
                        break
                    end

                    buffer:blit(
                        x,
                        y,
                        bg,
                        fg,
                        str:sub(i,i)
                    )

                    x=x+1
                end

            elseif token[1]==TOKEN_FG then
                fg=token[2]

            elseif token[1]==TOKEN_BG then
                bg=token[2]

            elseif token[1]==TOKEN_RESET_FG then
                fg=nil
            elseif token[1]==TOKEN_RESET_BG then
                bg=nil
            end
        end

        y=y+1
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

function Text:__eq(other)
    if getmetatable(other) ~= Text then return false end
    return (self.id == other.id) and (other.type == "text")
end