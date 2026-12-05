--#include screen/VerGLWindow.lua
--#include render/Text.lua
--#include render/Sprite.lua

local function validateRenderable(object,logPrefix,log)
    if not object then return false
    elseif type(object) ~= "table" then
        table.insert(log,logPrefix..": parsed object is not a object")
        return false
    elseif type(object.blitToBuffer) ~= "function" then
        table.insert(log,logPrefix..": parsed object does not contain a blitToBuffer function")
        return false
    --elseif type(object.isColliding) ~= "function" then
    --    table.insert(log,logPrefix..": parsed object does not contain a isColliding function")
    --    return false
    end

    return true
end

VerGL2D = {}
VerGL2D.__index = VerGL2D

---this method is used to create a new VerGL instance from a VerGLWindow
---@param window VerGLWindow the window as the buffer space
---@return VerGL2D VerGLObject the VerGL2D object
---@see screen/VerGLWindow VerGLWindow VerGL's window class
function VerGL2D:new0(window)
    local obj = {}

    if not window then error("provided window is nil")
    elseif getmetatable(window) ~= VerGLWindow then error("provided window is not instance of VerGLWindow") end

    obj.window = window
    obj.objects = {}
    obj.maxPriority = 0 --used to know to how far i have to iterate when blit-ing to the buffer

    obj.errorLog = {}

    setmetatable(obj, self)
    return obj
end

---this method is used to create a new VerGL instance
---@param x number the x coordinate on screen of the graphics frame
---@param y number the y coordinate on screen of the graphics frame
---@param width number the width of the graphics frame
---@param height number the height of the graphics frame
---@param peripheral table|nil the output peripheral (has to be aligned with term.redirect) will default to term if not provided
---@param normColor number|nil the background color of the graphics frame will default to black if not provided
---@param normTxtColor number|nil the text color of the graphics frame will default to white if not provided
---@return VerGL2D VerGLObject the VerGL2D object
---@example local gfx = VerGL2D:new1(1,1,20,10)
---@explanation this creates a VerGL2D frame at the top corner of the screen that is 20x10 in size
function VerGL2D:new1(x,y,width,height,peripheral,normColor,normTxtColor)
    local obj = {}

    obj.window = VerGLWindow:new(x,y,width,height,peripheral,normColor,normTxtColor)
    obj.objects = {}
    obj.maxPriority = 0 --used vto know to how far i have to iterate when blit-ing to the buffer

    obj.errorLog = {}

    setmetatable(obj, self)
    return obj
end

---this method gets the internal VerGLWindow of this graphics frame
---@return VerGLWindow window the VerGLWindow instance inside fo this graphics frame
---@see screen/VerGLWindow VerGLWindow VerGL's window class
function VerGL2D:getWindow()
    return self.window
end

---this method adds an object into the render pool (at the top)
---@param object table this is the renderable object (has to have a blitToBuffer method)
---@see render/Sprite Sprite Object that renders an image
---@see render/Text Text Object that renders a paragraph
function VerGL2D:addRenderableObject0(object)
    if not validateRenderable(object,"addRenderableObject0",self.errorLog) then return end

    table.insert(self.objects,object)
    self.maxPriority = self.maxPriority + 1
end

---this method adds an object into the render pool with the given priority (uses table.insert)
---@param object table this is the renderable object (has to have a blitToBuffer method)
---@param priority number this is the priority, higher renders on top of lower (takes absolute value)
function VerGL2D:addRenderableObject1(object,priority)
    if type(priority) ~= "number" then
        table.insert(self.errorLog,"addRenderableObject1: parsed in priority must be a number")
        return

    elseif not validateRenderable(object,"addRenderableObject1",self.errorLog) then return end

    priority = math.abs(priority)

    table.insert(self.objects,priority,object)

    --if the given priority is bigger than the biggest priority then set the biggest priority to the provided one otherwise increase by 1 to make indexing work with holes in the table
    if priority > self.maxPriority then self.maxPriority = priority
    else self.maxPriority = self.maxPriority + 1 end
end

---this method removes an object from the rendering pool
---@param object table this is the object you want to remove (has to pass a `==` check)
function VerGL2D:removeRenderableObject0(object)
    if not validateRenderable(object,"removeRenderableObject0",self.errorLog) then return end

    local lastPriority = 0

    for i=1,self.maxPriority do
        if object == self.objects[i] then
            table.remove(self.objects,i)
            if i >= self.maxPriority then
                self.maxPriority = lastPriority --set the maximum objects index back to the last real object in the table
            else
                self.maxPriority = self.maxPriority-1
            end
            return true --found & removed it
        end
        if object then
            lastPriority = i
        end
    end
    return false --couldn't find it
end


---this method removes an object from the rendering pool
---@param priority number the priority of the object you want to remove
function VerGL2D:removeRenderableObject1(priority)
    if not priority then
        table.insert(self.errorLog,"removeRenderableObject1: parsed in priority is nil")
        return
    elseif self.maxPriority < priority then
        table.insert(self.errorLog,"removeRenderableObject1: parsed in priority is not an existing priority")
        return
    end
    self:removeRenderableObject0(self.objects[priority])
end

---this method changes the priority of an object
---@param object table the object who's priority you want to change (has to pass a `==` check)
---@param newPriority number the new priority of the object
function VerGL2D:changePriority(object,newPriority)
    self:removeRenderableObject0(object) --remove the reference's old placement
    self:addRenderableObject1(object,newPriority) --insert the reference at a new place in the render list
end

---this method returns the rendering pool
---@return table renderTbl this is a table in which all objects that currently render are
---@warn returns a direct reference of all objects SO DO NOT MUTATE
function VerGL2D:getRenderList()
    return self.objects
end

---this method turns screen coords to VerGL coords
---@param vec Vector2 the two dimensional vector in screen coords
---@return Vector2 screenVec a two dimensional vector in VerGL coords
function VerGL2D:toVerGLCoords0(vec)
    if not validateObj(vec,Vector2.getMetatable()) then error("given object is not a vector") end

    local x,y = self.window:toVerGLCoords(vec.x, vec.y)
    return Vector2.new(x,y)
end

---this method turns screen coords to VerGL coords
---@param xIn number the x coord on screen
---@param yIn number the y coord on screen
---@return Vector2 screenVec a two dimensional vector in VerGL coords
function VerGL2D:toVerGLCoords1(xIn,yIn)
    if type(xIn) ~= "number" or type(yIn) ~= "number" then error("x and y must be numbers") end

    local x,y = self.window:toVerGLCoords(xIn, yIn)
    return Vector2.new(x,y)
end

---this method refreshes the buffer and calls all objects in the render pool to blit to buffer
function VerGL2D:blitToBuffer()
    self.window:refreshBuffer() --reset the buffer to default values (normColor,normTxtColor & no text)
    self:blitToBufferNoRefresh()
end

---this method calls all objects in the render pool to blit to buffer
---@warn does not refresh the buffer it self so last frame is preserved
function VerGL2D:blitToBufferNoRefresh()
    local object
    local toBeRemoved = {}
    local buffer = self.window:getBuffer()

    local renderIndex = 0
    local function handleError(msg)
        table.insert(toBeRemoved,renderIndex)
        table.insert(self.errorLog,"blitToBuffer: removed object from render. object with priority "..renderIndex.." threw an error whilst writing to buffer. message: "..msg)
    end

    for i=1,self.maxPriority do
        object = self.objects[i]

        if object then
            renderIndex = i
            xpcall(
                object.blitToBuffer,
                handleError,
                object,
                buffer
            )
        end
    end
    for i=#toBeRemoved,1,-1 do
        local pos = toBeRemoved[i]
        self.objects[pos] = nil

        if pos >= self.maxPriority then
            local newMaxPriority = 0
            for j=1,#self.objects do
                if object then
                    newMaxPriority = j
                end
            end

            self.maxPriority = newMaxPriority
        end
    end
end

---this method renders the buffer onto the screen
function VerGL2D:flipBuffer()
    self.window:flipBuffer()
end

---this method returns all errors that happened in the render loop since last call of this method
---@return table errorLog a table of error massages
---@example locale errors = frame:dumpErrorLog()
---@example for i=1,#errors do
---@example     print(errors[i])
---@example end
---@explanation this gets the errors and prints them out
function VerGL2D:dumpErrorLog()
    local log = {}
    for i=1,#self.errorLog do
        log[i] = self.errorLog[i]
    end
    self.errorLog = {}
    return log
end