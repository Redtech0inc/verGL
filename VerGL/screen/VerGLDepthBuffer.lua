VerGLDepthBuffer = {}
VerGLDepthBuffer.__index = VerGLDepthBuffer

---creates a new 3D buffer
---@param width number the width of the buffer
---@param height number the height of the buffer
---@param zFar number this is the far clipping plane (original z point for every pixel)
---@param defaultZ number a Z coordinate assign if a `blit` operation is not provided with one
---@param color number|nil the default background color, defaults to `colors.black`if not provided
---@param textColor number|nil the default text color, defaults to `colors.white`if not provided
---@warn will crash upon rendering if not not provided with a real color values
function VerGLDepthBuffer:new(width,height,zFar,defaultZ,color,textColor)
    local obj = {}

    if type(width) ~= "number" then obj.width = 5
    elseif width < 5 then obj.width = 5
    else obj.width = math.floor(width)
    end

    if type(height) ~= "number" then obj.height = 5
    elseif height < 5 then obj.height = 5
    else obj.height = math.floor(height)
    end

    if type(zFar) ~= "number" then obj.zFar = 100
    elseif zFar < 0 then obj.zFar = 100
    else obj.zFar = zFar
    end

    if type(defaultZ) ~= "number" then obj.defaultZ = 0
    elseif defaultZ < 0 or defaultZ > obj.zFar then obj.defaultZ = 0
    else obj.defaultZ = defaultZ
    end

    obj.color = color or colors.black
    obj.textColor = textColor or colors.white

    obj.colBuffer = {}
    obj.txtColBuffer = {}
    obj.txtBuffer = {}
    obj.depthBuffer = {}

    for i=1, width do
        table.insert(obj.colBuffer,{})
        table.insert(obj.txtColBuffer,{})
        table.insert(obj.txtBuffer,{})
        table.insert(obj.depthBuffer,{})
        for j=1, height do
            table.insert(obj.colBuffer[i],obj.color)
            table.insert(obj.txtColBuffer[i],obj.textColor)
            table.insert(obj.txtBuffer[i]," ")
            table.insert(obj.depthBuffer[i],obj.zFar)
        end
    end

    setmetatable(obj, self)
    return obj
end

---retrieves the width of this buffer
---@return number width the width
function VerGLDepthBuffer:getWidth()
    return self.width
end

---retrieves the height of this buffer
---@return number width the height
function VerGLDepthBuffer:getHeight()
    return self.height
end

---retrieves the size of this buffer
---@return number width the width of this buffer
---@return number height the height of this buffer
function VerGLDepthBuffer:getSize()
    return self.width, self.height
end

---retrieves the color of this buffer
---@return number color the default background color
function VerGLDepthBuffer:getColor()
    return self.color
end

---retrieves the text color of this buffer
---@return number textColor the default text color
function VerGLDepthBuffer:getTextColor()
    return self.textColor
end

--TODO: rename zFar cause that sh*t don't make sense

---retrieves the far clipping plane
---@return number zFar the original depth of every pixel
function VerGLDepthBuffer:getZFar()
    return self.zFar
end

---retrieves the default z distance of pixels
---@return number defaultZ the z point used for `blit` calls that don't define one
---@see #blit VerGLDepthBuffer:blit the way to write to this buffer
function VerGLDepthBuffer:getDefaultZ()
    return self.defaultZ
end

---sets the color of this buffer
---@param color number the new default background color
function VerGLDepthBuffer:setBackgroundColor(color)
    for x=1,self.width do
        for y=1,self.height do
            self.colBuffer[x][y] = color
            self.depthBuffer[x][y] = self.zFar
        end
    end
end

---sets the text color of this buffer
---@param color number the new default text color
function VerGLDepthBuffer:setTextColor(color)
    for x=1,self.width do
        for y=1,self.height do
            self.txtColBuffer[x][y] = color
            self.depthBuffer[x][y] = self.zFar
        end
    end
end

---sets a character for every pixel
---@param char string the character you want to cover the buffer with
function VerGLDepthBuffer:setChar0(char)
    char = string.sub(tostring(char),1,1)
    for x=1,self.width do
        for y=1,self.height do
            self.txtBuffer[x][y] = char
            self.depthBuffer[x][y] = self.zFar
        end
    end
end

---sets a character for a specific pixel
---@param x number the X coordinate to put the char at (screen coords)
---@param y number the Y coordinate to put the char at (screen coords)
---@param char string the character you want to put in the buffer
---@param pointZ number|nil used for accomplishing depth perception, will use `defaultZ` if not provided (to enable 2D assets in 3D space) 
---@warn x and y have to be in the buffer otherwise it will return
function VerGLDepthBuffer:setChar1(x,y,char,pointZ)
    char = string.sub(tostring(char),1,1)

    if x < 1 or x > self.width then return end
    if y < 1 or y > self.height then return end

    x = math.floor(x)
    y = math.floor(y)

    if type(pointZ) ~= "number" then pointZ = self.defaultZ
    elseif pointZ < 0 then pointZ = self.defaultZ
    end

    if self.depthBuffer[x][y] >= pointZ then return end
    self.depthBuffer[x][y] = pointZ

    self.txtBuffer[x][y] = char
end

---tells you if this buffer supports depth
---@return boolean is3D `true`, i mean its a 3D buffer of course it supports depth, that's its only purpose
function VerGLDepthBuffer:supportsDepth()
    return true
end

---sets the background color of all pixels to the default background color
function VerGLDepthBuffer:refreshColor()
    self:setBackgroundColor(self.color)
end

---sets the text color of all pixels to the default text color
function VerGLDepthBuffer:refreshTextColor()
    self:setTextColor(self.textColor)
end

---sets the text of all pixels to a space
function VerGLDepthBuffer:refreshText()
    self:setChar0(" ")
end

---resets all pixels in the buffer to their original form
function VerGLDepthBuffer:refresh()
    self:refreshColor()
    self:refreshTextColor()
    self:refreshText()
end

---sets a pixel to a desired state
---@param x number the X coordinate of the pixel you want to write to (screen coords)
---@param y number the Y coordinate of the pixel you want to write to (screen coords)
---@param color number the color you want to set the pixel to
---@param textCol number the color you want to set the pixel's text to
---@param text string a string that will be written to as many pixels as required, uses bold wrapping (will wrap if there isn't enough space)
---@param pointZ number|nil used for accomplishing depth perception, will use `defaultZ` if not provided (to enable 2D assets in 3D space)
---@warn call is skipped if x or y is not in the buffer
function VerGLDepthBuffer:blit(x,y,color,textCol,text,pointZ) --put pointZ as last one so that 2D operations still work as usual
    --check if the coords are in the buffer
    if x < 1 or x > self.width then return end
    if y < 1 or y > self.height then return end

    x = math.floor(x)
    y = math.floor(y)

    if type(pointZ) ~= "number" then pointZ = self.defaultZ
    elseif pointZ < 0 then pointZ = self.defaultZ
    end

    if self.depthBuffer[x][y] >= pointZ then return end
    self.depthBuffer[x][y] = pointZ

    --set colors from given inputs
    if color and not text then self.colBuffer[x][y] = color end
    if textCol and not text then self.txtColBuffer[x][y] = textCol end

    --blit the text and wrap dynamically
    if text then
        text = tostring(text)
        --quick skip if the text is already just 1 char
        if #text == 1 then
            self.txtBuffer[x][y] = text

            if color then self.colBuffer[x][y] = color end
            if textCol then self.txtColBuffer[x][y] = textCol end

            return
        end

        local writingX, writingY = x, y
        for i=1,#text do
            if writingX > self.width then
                writingX = 1
                writingY = writingY + 1
                if writingY > self.height then return end
            end
            self.txtBuffer[writingX][writingY] = string.sub(text,i,i)

            if color then self.colBuffer[writingX][writingY] = color end
            if textCol then self.txtColBuffer[writingX][writingY] = textCol end --set text color accordingly

            writingX = writingX + 1
        end
    end
end

---renders the buffer to the screen
---@param output table the output peripheral to render to (must be like `term`)
---@param x number the X coord of the point where the buffer starts to render (screen coords)
---@param y number the Y coord of the point where the buffer starts to render (screen coords)
function VerGLDepthBuffer:flip(output, x, y)
    --gather initial values from terminal
    local initialX, initialY = output.getCursorPos()
    local initialCol, initialTxtCol = output.getBackgroundColor(), output.getTextColor()
    local initialCursorBlink = output.getCursorBlink()

    --flip the buffer to the screen
    output.setCursorBlink(false)
    for w = 1, self.width do
        for h = 1, self.height do
            output.setCursorPos(x+w-1,y+h-1)
            output.setBackgroundColor(self.colBuffer[w][h])
            output.setTextColor(self.txtColBuffer[w][h])
            output.write(self.txtBuffer[w][h])
        end
    end

    --reset values to before flipping the buffer
    output.setCursorPos(initialX,initialY)
    output.setBackgroundColor(initialCol)
    output.setTextColor(initialTxtCol)
    output.setCursorBlink(initialCursorBlink)
end