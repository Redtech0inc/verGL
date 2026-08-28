VerGLDepthBuffer = {}
VerGLDepthBuffer.__index = VerGLDepthBuffer

function VerGLDepthBuffer:new(width,height,zNear,defaultZ,color,textColor)
    local obj = {}

    if type(width) ~= "number" then obj.width = 5
    elseif width < 5 then obj.width = 5
    else obj.width = math.floor(width)
    end

    if type(height) ~= "number" then obj.height = 5
    elseif height < 5 then obj.height = 5
    else obj.height = math.floor(height)
    end

    if type(zNear) ~= "number" then obj.zNear = 100
    elseif zNear < 0 then obj.zNear = 100
    else obj.zNear = zNear
    end

    if type(defaultZ) ~= "number" then obj.defaultZ = 0
    elseif defaultZ < 0 or defaultZ > obj.zNear then obj.defaultZ = 0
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
            table.insert(obj.depthBuffer[i],obj.zNear)
        end
    end

    setmetatable(obj, self)
    return obj
end

function VerGLDepthBuffer:getWidth()
    return self.width
end

function VerGLDepthBuffer:getHeight()
    return self.height
end

function VerGLDepthBuffer:getSize()
    return self.width, self.height
end

function VerGLDepthBuffer:getColor()
    return self.color
end

function VerGLDepthBuffer:getTextColor()
    return self.textColor
end

function VerGLDepthBuffer:setBackgroundColor(color)
    for x=1,self.width do
        for y=1,self.height do
            self.colBuffer[x][y] = color
            self.depthBuffer[x][y] = self.zNear
        end
    end
end

function VerGLDepthBuffer:setTextColor(color)
    for x=1,self.width do
        for y=1,self.height do
            self.txtColBuffer[x][y] = color
            self.depthBuffer[x][y] = self.zNear
        end
    end
end

function VerGLDepthBuffer:setChar0(char)
    char = string.sub(tostring(char),1,1)
    for x=1,self.width do
        for y=1,self.height do
            self.txtBuffer[x][y] = char
            self.depthBuffer[x][y] = self.zNear
        end
    end
end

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

function VerGLDepthBuffer:supportsDepth()
    return true
end

function VerGLDepthBuffer:refreshColor()
    self:setBackgroundColor(self.color)
end

function VerGLDepthBuffer:refreshTextColor()
    self:setTextColor(self.textColor)
end

function VerGLDepthBuffer:refreshText()
    self:setChar0(" ")
end

function VerGLDepthBuffer:refresh()
    self:refreshColor()
    self:refreshTextColor()
    self:refreshText()
end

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