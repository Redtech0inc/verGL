local function recursiveSearch(preDir, target)
    local files = fs.list(preDir)
    local file, filePath, finalPath
    for i=1,#files do
        file = files[i]
        filePath = preDir.."/"..file
        if file == target then --target file is right here in this directory
            return filePath
        elseif fs.isDir(filePath) then
            finalPath = recursiveSearch(filePath, target)
            if finalPath then return finalPath end
        end end
    return nil
end
local function findPackage(startDir,targetFile)
    targetFile = tostring(targetFile)..".lua" --add a .lua so that the require style string is matchable to fs file names
    startDir = tostring(startDir or "")
    local files = fs.list(startDir)
    if #files == 0 then error("no files found in directory '"..startDir.."'") end
    local file,filePath,finalPath
    for i=1,#files do
        file = files[i]
        if #startDir == 0 then
            filePath = startDir..file
        else
            filePath = startDir.."/"..file
        end
        if file == targetFile then --target file is right here in this directory
            return filePath
        elseif fs.isDir(filePath) then
            finalPath = recursiveSearch(filePath, targetFile)
            if finalPath then
                return finalPath:sub(1,#finalPath-4) --chop of the .lua to be requiarable
        end end
    end
    error("could not find file '"..targetFile.."'")
end

local mountPath = shell.dir()
if mountPath == "rom/" then mountPath = "" end

require(findPackage(mountPath,"CollisionShape"))

Text = {}
Text.__index = Text

local id = 0

local colorTable = {}
colorTable["0"] = colors.white
colorTable["1"] = colors.orange
colorTable["2"] = colors.magenta
colorTable["3"] = colors.lightBlue
colorTable["4"] = colors.yellow
colorTable["5"] = colors.lime
colorTable["6"] = colors.pink
colorTable["7"] = colors.gray
colorTable["8"] = colors.lightGray
colorTable["9"] = colors.cyan
colorTable["a"] = colors.purple
colorTable["b"] = colors.blue
colorTable["c"] = colors.brown
colorTable["d"] = colors.green
colorTable["e"] = colors.red
colorTable["f"] = colors.black
colorTable["r"] = true

local function getColor(letter)
    local colorOut = colorTable[letter]
    if colorOut then return colorOut end
    return nil
end

local TOKEN_TEXT  = 0
local TOKEN_FG    = 1
local TOKEN_BG    = 2
local TOKEN_RESET_FG = 3
local TOKEN_RESET_BG = 4
local TOKEN_NEWLINE = 5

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

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

function Text:new(pos,text,wrapped,maxWidth)
    local obj = {}

    obj.pos = pos or Vector2:new(0,0)
    obj.pos = obj.pos:floor()

    obj.text = tostring(text)

    obj.wrapped = wrapped

    obj.maxWidth = maxWidth

    if type(self.maxWidth) == "number" then
        if obj.maxWidth < 3 then obj.maxWidth = 3 end
    end

    obj.wrappedText = nil

    obj.id = id --identifier to be able to find the object
    obj.type = "text"

    obj.nativeCollision = CollisionShape:new()

    id = id + 1

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Text:getPos()
    return self.pos:copy()
end

function Text:setPos(pos)
    if not pos then error("given position is nil")
    elseif getmetatable(pos) ~= Vector2.getMetatable() then error("given position is not a instance of Vector2")
    end
    self.pos = pos:floor()
    self.nativeCollision:setPos(self.pos)

    self.wrappedText = nil
end

function Text:getText()
    return self.text
end

function Text:setText(text)
    local text = tostring(text)
    if self.text == text then return end

    self.text = text

    self.wrappedText = nil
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

function Text:isWrapped()
    return self.wrapped
end

function Text:setWrapped(wrapped)
    self.wrapped = wrapped
end

function Text:getNativeCollisionShape()
    return self.nativeCollision
end

function Text:isCollidingWithPoint(vector)
    return self.nativeCollision:isCollidingWithPoint(vector)
end

function Text:isCollidingWithCollider(collider)
    return self.nativeCollision:isCollidingWithCollider(collider)
end

function Text:isCollidingWithCollisionShape(shape)
    return self.nativeCollision:isCollidingWithCollisionShape(shape)
end

function Text:isCollidingWithObject(collidingObj)
    if type(collidingObj) ~= "table" then error("collidingObj is not a object")
    elseif type(collidingObj.getNativeCollisionShape) ~= "function" then error("collidingObj does not have a native collision shape")
    end

    local shape = collidingObj:getNativeCollisionShape()
    if not validateObj(shape,CollisionShape) then error("collidingObj does not return a CollisionShape from getNativeCollisionShape") end

    self:isCollidingWithCollisionShape(shape)
end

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
end

function Text:__eq(other)
    if getmetatable(other) ~= Text then return false end
    return (self.id == other.id) and (other.type == "text")
end