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
    local file,finalPath
    for i=1,#files do
        file = files[i]
        if file == targetFile then --target file is right here in this directory
            return file
        elseif fs.isDir(file) then
            finalPath = recursiveSearch(file, targetFile)
            if finalPath then
                return finalPath:sub(1,#finalPath-4) --chop of the .lua to be requiarable
        end end
    end
    error("could not find file '"..targetFile.."'")
end

local mountPath = shell.dir()
if mountPath == "rom/" then mountPath = "" end

require(findPackage(mountPath,"JsonParser"))

ColorMatrix = {}
ColorMatrix.__index = ColorMatrix

local function copyMatrix(input,width,height)
    local output = {}

    local subTable
    for i=1,width do
        subTable = input[i]

        if type(subTable) == "table" then
            output[i] = {}

            for j=1,height do

                output[i][j] = subTable[j]
            end
        end
    end
    return output
end

local function enforceJsonFormat(compact,spaces)
    if compact then return ""
    elseif type(spaces) ~= "number" then return "    "
    elseif spaces==1 then return "    "
    end

    local output = ""
    for _=1,spaces do
        output = output.."    "
    end
    return output
end

local function toStringJsonStyle(value)
    if value then return tostring(value) end
    return "null"
end

function ColorMatrix:new0()
    return ColorMatrix:new1({{}},0,0)
end

function ColorMatrix:new1(matrix,width,height)
    local obj = {}

    matrix = matrix or {{}}

    if type(width) ~= "number" then width = 0
    elseif width < 0 then width = 0
    else width = math.floor(width) end

    if type(height) ~= "number" then height = 0
    elseif height < 0 then height = 0
    else height = math.floor(height) end

    obj.width = width
    obj.height = height

    obj.mtx = copyMatrix(matrix,obj.width,obj.height)

    setmetatable(obj, self)
    return obj
end

function ColorMatrix:setMatrix0(mtx)
    if self.width == 0 or self.height == 0 then return end

    if type(mtx) ~= "table" then error("parsed argument is not a table") end

    self.mtx = copyMatrix(mtx,self.width,self.height)
end

function ColorMatrix:setMatrix1(mtx,width,height)
    if type(width) ~= "number" then width = 0
    elseif width < 0 then width = 0 end
    if type(height) ~= "number" then height = 0
    elseif height < 0 then height = 0 end

    self.width = width
    self.height = height

    self:setMatrix0(mtx)
end

function ColorMatrix:setWidth(width)
    if type(width) ~= "number" then width = 0
    elseif width < 0 then width = 0 end

    self.width = width
end

function ColorMatrix:getWidth()
    return self.width
end

function ColorMatrix:setHeight(height)
    if type(height) ~= "number" then height = 0
    elseif height < 0 then height = 0 end

    self.height = height
end

function ColorMatrix:getHeight()
    return self.height
end

function ColorMatrix:setSize(width,height)
    if type(width) ~= "number" then width = 0
    elseif width < 0 then width = 0 end
    if type(height) ~= "number" then height = 0
    elseif height < 0 then height = 0 end

    self.width = width
    self.height = height
end

function ColorMatrix:getSize()
    return self.width, self.height
end

function ColorMatrix:slice(x,y,width,height)
    if type(x) ~= "number" then error("x is not a number")
    elseif type(y) ~= "number" then error("y is not a number")
    elseif type(width) ~= "number" then error("width is not a number")
    elseif  type(height) ~= "number" then error("height is not a number")
    elseif width < 1 or height < 1 then error("width and hight must be at least 1")
    end

    local matrix = {}

    for i=1,width do
        matrix[i] = {}
        for j=1,height do

            local subTable = self.mtx[x+(i-1)]
            if type(subTable) == "table" then matrix[i][j] = subTable[y+(j-1)]
            else matrix[i][j] = nil end
        end
    end

    return ColorMatrix:new1(matrix,width,height)
end

function ColorMatrix:getMatrix()
    return copyMatrix(self.mtx,self.width,self.height)
end

function ColorMatrix:toJson(isCompact,indents)
    local parser = JsonParser:new()

    parser:putValue("width",self.width)
    parser:putValue("height",self.height)

    local mtx = JsonArray:new()
    local subMtx
    for i=1,self.width do
        subMtx = JsonArray:new()
        for j=1,self.height do
            if type(self.mtx[i]) == "table" then subMtx:push(self.mtx[i][j]) end
        end
        mtx:push(subMtx)
    end
    parser:putValue("mtx",mtx)

    return parser:toJson(isCompact,indents)
end