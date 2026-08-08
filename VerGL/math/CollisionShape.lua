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

require(findPackage(mountPath,"Collider"))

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

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

function CollisionShape:new()
    local obj = {}

    obj.colliders = {}

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function CollisionShape:addCollider(collider)
    if not validateObj(collider,Collider) then error("parsed object is not a valid collider") end

    table.insert(self.colliders,collider)
    return #self.colliders
end

function CollisionShape:removeCollider(index)
    if index > #self.colliders then return false
    elseif table.remove(self.colliders,index) then return true
    end

    return false
end

function CollisionShape:clear()
    self.colliders = {}
end

function CollisionShape:setPos(pos)
    for i=1,#self.colliders do
        self.colliders[i]:setRefPos(pos)
    end
end

function CollisionShape:isCollidingWithPoint(vector)
    local output
    for i=1,#self.colliders do
        output = self.colliders[i]:isCollidingWithPoint(vector)
        if output then return true end
    end
    return false
end

function CollisionShape:isCollidingWithCollider(collider)
    local output
    for i=1,#self.colliders do
        output = self.colliders[i]:isCollidingWithCollider(collider)
        if output then return true end
    end
    return false
end

function CollisionShape:isCollidingWithCollisionShape(shape)
    if not validateObj(shape,CollisionShape) then error("shape is not a CollisionShape object") end

    local output
    for i=1,#self.colliders do
        output = shape:isCollidingWithCollider(self.colliders[i])
        if output then return true end
    end
    return false
end

function CollisionShape:renderBoxes(buffer,color)
    if type(color) == "number" then color = {color}
    elseif type(color) ~= "table" then error("argument 'color' must be a color value or table of color values")
    elseif #color == 0 then error("color value table must have at least one element")
    end

    local currentColorIndex = 1
    local currentColor

    for i=1,#self.colliders do

        currentColor = color[currentColorIndex]
        if type(currentColor) ~= "number" then error("currentColor is not a number") end

        self.colliders[i]:renderBox(buffer,currentColor)

        if currentColorIndex == #color then currentColorIndex = 1
        else currentColorIndex = currentColorIndex + 1 end
    end
end

function CollisionShape:renderOutlines(buffer,color)
    if type(color) == "number" then color = {color}
    elseif type(color) ~= "table" then error("argument 'color' must be a color value or table of color values")
    elseif #color == 0 then error("color value table must have at least one element")
    end

    local currentColorIndex = 1
    local currentColor

    for i=1,#self.colliders do

        currentColor = color[currentColorIndex]
        if type(currentColor) ~= "number" then error("element "..currentColorIndex.." of color table is not a number") end

        self.colliders[i]:renderOutline(buffer,currentColor)

        if currentColorIndex == #color then currentColorIndex = 1
        else currentColorIndex = currentColorIndex + 1 end
    end
end