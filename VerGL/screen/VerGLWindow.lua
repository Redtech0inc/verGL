--#include VerGLBuffer.lua
--#include VerGLDepthBuffer.lua

VerGLWindow = {}
VerGLWindow.__index = VerGLWindow

--check if the peripheral is a valid io medium
local function authPeripheral(output)
    if output == nil then return nil end
    for k, v in pairs(term.native()) do
        if type(k) == "string" and type(v) == "function" then
            if type(output[k]) ~= "function" then
                error("input peripheral is missing method: " .. k,2)
            end
        end
    end
    return output
end

local function hasMethods(obj,...)
    local names = {...}

    for i=1,#names do
        local name = tostring(names[i])
        if type(obj[name]) ~= "function" then return false end
    end
    return true
end

local function verifyBuffer(buffer)
    if type(buffer) ~= "table" then return false
    elseif not hasMethods(buffer,"getWidth","getHeight","getSize","refresh","flip","blit","supportsDepth") then return false
    end
    return true
end

---creates a new VerGLWindow which tells VerGL where the buffer should be and where to output it
---@param x number the X coordinate of the window's origin (upper left corner)
---@param y number the the Y coordinate of the window's origin (upper left corner)
---@param width number the width of the window
---@param height number the height of the window
---@param output table|nil the peripheral the window should render to (has to be align with `term.redirect` call), defaults to `term` if not provided
---@param color number|nil the default background color of the rendered window, defaults to `colors.black` if not provided
---@param textColor number|nil the default text color of the rendered window, defaults to `colors.white` if not provided
---@return VerGLWindow window a window made for 2D rendering
---@see VerGLBuffer VerGLBuffer the buffer used here
function VerGLWindow:new(x, y, width, height, output, color, textColor)
    local obj = {}

    if type(x) ~= "number" then obj.x = 1
    else obj.x = math.floor(x) end

    if type(y) ~= "number" then obj.y = 1
    else obj.y = math.floor(y) end

    obj.output = authPeripheral(output) or term;

    obj.buffer = VerGLBuffer:new(width,height,color,textColor)

    setmetatable(obj, self)
    return obj
end

---creates a new VerGLWindow which tells VerGL where the buffer should be and where to output it
---@param x number the X coordinate of the window's origin (upper left corner)
---@param y number the the Y coordinate of the window's origin (upper left corner)
---@param width number the width of the window
---@param height number the height of the window
---@param zFar number this is the far clipping plane (original z point for every pixel)
---@param defaultZ number a Z coordinate assign if a `blit` operation is not provided with one
---@param output table|nil the peripheral the window should render to (has to be align with `term.redirect`), defaults to `term` if not provided
---@param color number|nil the default background color of the rendered window, defaults to `colors.black` if not provided
---@param textColor number|nil the default text color of the rendered window, defaults to `colors.white` if not provided
---@see VerGLDepthBuffer VerGLDepthBuffer the 3D buffer used here
function VerGLWindow:new3D(x, y, width, height, zFar, defaultZ, output, color, textColor)
    local obj = {}

    if type(x) ~= "number" then obj.x = 1
    else obj.x = math.floor(x) end

    if type(y) ~= "number" then obj.y = 1
    else obj.y = math.floor(y) end

    obj.output = authPeripheral(output) or term;

    obj.buffer = VerGLDepthBuffer:new(width,height,zFar,defaultZ,color,textColor)

    setmetatable(obj, self)
    return obj
end

---gets the width of this window
---@return number width the current width of this window
function VerGLWindow:getWidth()
    return self.buffer:getWidth()
end

---gets the height of this window
---@return number height the current height of this window
function VerGLWindow:getHeight()
    return self.buffer:getHeight()
end

---gets the size of this window
---@return number width the current width of this window
---@return number height the current height of this window
function VerGLWindow:getSize()
    return self.buffer:getSize()
end

---gets the X coord of this window
---@return number x this window's x coord
function VerGLWindow:getX()
    return self.x
end

---gets the X coord of this window
---@return number y this window's x coord
function VerGLWindow:getY()
    return self.y
end

---sets the position of this window
---@param x number the new X coord of this window
---@param y number the new X coord of this window
function VerGLWindow:setPos(x, y)
    if type(x) ~= "number" then self.x = 1
    else self.x = math.floor(x) end

    if type(y) ~= "number" then self.y = 1
    else self.y = math.floor(y) end
end

---retrieves the buffer of this VerGLWindow
---@return VerGLBuffer|VerGLDepthBuffer|BufferObject buffer this window's buffer
---@see VerGLBuffer VerGLBuffer the default screen buffer of VerGL
---@see VerGLDepthBuffer VerGLDepthBuffer VerGL's default 3D screen buffer
function VerGLWindow:getBuffer()
    return self.buffer
end

---sets the buffer of this VerGLWindow
---@param buffer VerGLBuffer|VerGLDepthBuffer|BufferObject the new buffer of this window (has to be align with `term.redirect`)
---@see VerGLBuffer VerGLBuffer the default screen buffer of VerGL
---@see VerGLDepthBuffer VerGLDepthBuffer VerGL's default 3D screen buffer
function VerGLWindow:setBuffer(buffer)
    if not verifyBuffer(buffer) then error("input is not a buffer object") end
    self.buffer = buffer
end

---sets the new buffer of this VerGLWindow
---@param width number the new width of the window
---@param height number the new height of this window
---@param color number the new background color of this window, defaults to `colors.black` if not provided
---@param textColor number the new text color of this window, defaults to `colors.white` if not provided
---@see #changeBuffer3D VerGLWindow:changeBuffer3D called if the current buffer supports depth
---@see VerGLBuffer VerGLBuffer the default screen buffer of VerGL
function VerGLWindow:changeBuffer(width, height, color, textColor)
    if self:supportsDepth() then self:setBuffer3D(width, height, self.buffer:getZFar(), self.buffer:getDefaultZ(), color, textColor) end
    self:setBuffer(VerGLBuffer:new(width,height,color,textColor))
end

---sets the new buffer of this VerGLWindow
---@param width number the new width of the window
---@param height number the new height of this window
---@param zFar number this is the far clipping plane (original z point for every pixel)
---@param defaultZ number a Z coordinate assign if a `blit` operation is not provided with one
---@param color number the new background color of this window, defaults to `colors.black` if not provided
---@param textColor number the new text color of this window, defaults to `colors.white` if not provided
function VerGLWindow:changeBuffer3D(width, height, zFar, defaultZ, color, textColor)
    self:setBuffer(VerGLDepthBuffer:new(width,height,zFar,defaultZ,color,textColor))
end

---converts screen coords to this window's VerGL coords
---@param xIn number the X coord on screen
---@param yIn number the Y coord on screen
---@return number VerGLX the corresponding X coord in this window
---@return number VerGLY the corresponding Y coord in this window
function VerGLWindow:toVerGLCoords(xIn,yIn)
    return xIn-self.x, yIn-self.y
end

---tells you if this buffer is a 3D buffer
---@return boolean is3D `true` if the buffer supports Z comparison
function VerGLWindow:supportsDepth()
    return self.buffer:supportsDepth()
end

---resets the window's buffer for the next frame
function VerGLWindow:refreshBuffer()
    self.buffer:refresh()
end

---renders the window to the screen
function VerGLWindow:flipBuffer()
    self.buffer:flip(self.output,self.x,self.y)
end
