local mountPath = shell.getRunningProgram()
local pathDiv = string.find(mountPath,"/",nil,true)
if pathDiv == nil then
    require("VerGL/Vector2")
else
    mountPath = string.sub(mountPath,1,pathDiv)
    if mountPath == "rom/" then mountPath = "" end
    require(mountPath.."VerGL/Vector2")
end

Text = {}
Text.__index = Text

local id = 0

local function wrapText(text,x,width)
    x = x or term.getCursorPos()
    width = width or term.getSize()
    width = width- (x - 1)

    text = tostring(text)
    local textTable = {}
    local line = ""
    for rawLine in text:gmatch("([^\n]*)\n?") do
        local words = {}
        for word in rawLine:gmatch("%S+") do
            table.insert(words, word)
        end
        local i = 1
        while i <= #words do
            local word = words[i]
            if #word > width then
                if #line > 0 then
                    table.insert(textTable, line)
                    line = ""
                end
                while #word > width do
                    table.insert(textTable, word:sub(1, width))
                    word = word:sub(width + 1)
                end
                line = word
            elseif #line + #word + (line == "" and 0 or 1) > width then
                table.insert(textTable, line)
                line = word
            else
                line = (#line > 0) and (line .. " " .. word) or word
            end
            i = i + 1
        end
        if #line > 0 then
            table.insert(textTable, line)
            line = ""
        end
    end
    if #line > 0 then
        table.insert(textTable, line)
    end
    return textTable
end

function Text:new(pos,text,wrapped,maxWidth)
    local obj = {}

    obj.pos = pos or Vector2:new(0,0)

    obj.text = tostring(text)

    obj.wrapped = wrapped

    obj.maxWidth = maxWidth

    if type(self.maxWidth) == "number" then
        if obj.maxWidth < 3 then obj.maxWidth = 3 end
    end

    self.wrappedText = nil

    obj.id = id --identifier to be able to find the object
    obj.type = "text"

    id = id + 1

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Text:getPos()
    return self.pos
end

function Text:setPos(pos)
    if not pos then error("given position is nil")
    --elseif getmetatable(pos) ~= getmetatable(Vector2) then error("given position is not a instance of Vector2")
    end
    self.pos = pos
    if self.wrapped then self.wrappedText = nil end
end

function Text:getText()
    return self.text
end

function Text:setText(text)
    self.text = tostring(text)

    if not self.wrapped then self.wrappedText = {self.text}
    else self.wrappedText = nil end
end

function Text:getWrappedText(width)
    local output
    if self.wrapped then
        output = wrapText(self.text, self.pos.x+1,width)
    else
        output = self.wrappedText --in this case the text is already wrapped as 1 line
    end
    return output
end

function Text:isWrapped()
    return self.wrapped
end

function Text:setWrapped(wrapped)
    self.wrapped = wrapped
end

function Text:blitToBuffer(buffer)
    local width, height = buffer:getSize()
    if not self.wrappedText then
        local usedWidth = width

        --use self.maxWidth if specified as number and smaller than the screen width for wrapping
        if type(self.maxWidth) == "number" then
            if self.maxWidth < width then usedWidth = self.maxWidth end
        end

        self.wrappedText = wrapText(self.text, self.pos.x+1,usedWidth) --add 1 to x so it is screen coords
    end

    local realY
    for relY = 1,#self.wrappedText do

        realY = self.pos.y+relY
        if realY < 1 then goto skip0
        elseif realY > height then goto skip0 end

        buffer:blit(self.pos.x+1,realY,nil,nil,self.wrappedText[realY]) --TODO: add color formatting

        ::skip0::
    end
end