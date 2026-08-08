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

require(findPackage(mountPath,"VerGLWindow"))
require(findPackage(mountPath,"Sprite"))
require(findPackage(mountPath,"Text"))

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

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

function VerGL2D:new0(window)
    local obj = {}

    if not window then error("provided window is nil")
    elseif getmetatable(window) ~= VerGLWindow then error("provided window is not instance of VerGLWindow") end

    obj.window = window
    obj.objects = {}
    obj.maxPriority = 0 --used to know to how far i have to iterate when blit-ing to the buffer

    obj.errorLog = {}

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function VerGL2D:new1(x,y,width,height,peripheral,normColor,normTxtColor)
    local obj = {}

    obj.window = VerGLWindow:new(x,y,width,height,peripheral,normColor,normTxtColor)
    obj.objects = {}
    obj.maxPriority = 0 --used vto know to how far i have to iterate when blit-ing to the buffer

    obj.errorLog = {}

    setmetatable(obj, self)
    self.__index = self
    return obj
end


function VerGL2D:getWindow()
    return self.window
end

function VerGL2D:addRenderableObject0(object)
    if not validateRenderable(object,"addRenderableObject0",self.errorLog) then return end

    table.insert(self.objects,object)
    self.maxPriority = self.maxPriority + 1
end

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

function VerGL2D:changePriority(object,newPriority)
    self:removeRenderableObject0(object) --remove the reference's old placement
    self:addRenderableObject1(object,newPriority) --insert the reference at a new place in the render list
end

function VerGL2D:getRenderList()
    return self.objects
end

function VerGL2D:toVerGLCoords0(vec)
    if not validateObj(vec,Vector2.getMetatable()) then error("given object is not a vector") end

    local x,y = self.window:toVerGLCoords(vec.x, vec.y)
    return Vector2:new(x,y)
end

function VerGL2D:toVerGLCoords1(xIn,yIn)
    if type(xIn) ~= "number" or type(yIn) ~= "number" then error("x and y must be numbers") end

    local x,y = self.window:toVerGLCoords(xIn, yIn)
    return Vector2:new(x,y)
end

function VerGL2D:blitToBuffer()
    self.window:getBuffer():refresh() --reset the buffer to default values (normColor,normTxtColor & no text)
    self:blitToBufferNoRefresh()
end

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

function VerGL2D:flipBuffer()
    self.window:flipBuffer()
end

function VerGL2D:dumpErrorLog()
    local log = {}
    for i=1,#self.errorLog do
        log[i] = self.errorLog[i]
    end
    self.errorLog = {}
    return log
end