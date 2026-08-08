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

require(findPackage(mountPath,"VerGLBuffer"))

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

function VerGLWindow:new(x, y, width, height, output, color, textColor)
    local obj = {}

    if type(x) ~= "number" then obj.x = 1
    elseif x < 1 then obj.x = 1
    else obj.x = math.floor(x) end

    if type(y) ~= "number" then obj.y = 1
    elseif y < 1 then obj.y = 1
    else obj.y = math.floor(y) end

    obj.output = authPeripheral(output) or term;

    obj.buffer = VerGLBuffer:new(width,height,color,textColor)

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function VerGLWindow:getWidth()
    return self.buffer:getWidth()
end

function VerGLWindow:getHeight()
    return self.buffer:getHeight()
end

function VerGLWindow:getSize()
    return self.buffer:getSize()
end

function VerGLWindow:getX()
    return self.x
end

function VerGLWindow:getY()
    return self.y
end

function VerGLWindow:getBuffer()
    return self.buffer
end

function VerGLWindow:setBuffer(buffer)
    if getmetatable(buffer) ~= VerGLBuffer then error("input is not a instance of VerGLBuffer") end
    self.buffer = buffer
end

function VerGLWindow:toVerGLCoords(xIn,yIn)
    return xIn-self.x, yIn-self.y
end

function VerGLWindow:refreshBuffer()
    self.buffer:refresh()
end

function VerGLWindow:flipBuffer()
    self.buffer:flip(self.output,self.x,self.y)
end