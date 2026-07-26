local mountPath = shell.getRunningProgram()
local pathDiv = string.find(mountPath,"/",nil,true)

if pathDiv == nil then mountPath = ""
else mountPath = string.sub(mountPath,1,pathDiv) end
if mountPath == "rom/" then mountPath = "" end

require(mountPath.."VerGL/VerGLWindow")
require(mountPath.."VerGL/Sprite")
require(mountPath.."VerGL/Text")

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
    if not object then
        table.insert(self.errorLog,"addRenderableObject0: parsed in object is nil")
        return
    end

    table.insert(self.objects,object)
    self.maxPriority = self.maxPriority + 1
end

function VerGL2D:addRenderableObject1(object,priority)
    if type(priority) ~= "number" then
        table.insert(self.errorLog,"addRenderableObject1: parsed in priority must be a number")
        return
    elseif not object then
        table.insert(self.errorLog,"addRenderableObject1: parsed in object is nil")
        return
    end

    priority = math.abs(priority)

    table.insert(self.objects,priority,object)

    --if the given priority is bigger than the biggest priority then set the biggest priority to the provided one otherwise increase by 1 to make indexing work with holes in the table
    if priority > self.maxPriority then self.maxPriority = priority
    else self.maxPriority = self.maxPriority + 1 end
end

function VerGL2D:removeRenderableObject0(object)
    if not object then
        table.insert(self.errorLog,"removeRenderableObject0: parsed in object is nil")
        return
    end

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

        if not object then goto skip0 --skip cause object is nil (could be a hole in the priority sorted table)
        elseif type(object) ~= "table" then --schedule remove & skip cause object isn't a table aka a instance
            table.insert(toBeRemoved,i)
            table.insert(self.errorLog,"blitToBuffer: removed object from render. object with priority "..i.." wasn't a renderable object")
            goto skip0
        elseif type(object.blitToBuffer) ~= "function" then --if the object does not contain a function under the name blitToBuffer we skip this iteration
            table.insert(toBeRemoved,i)
            table.insert(self.errorLog,"blitToBuffer: removed object from render. object with priority "..i.." did not have a blitToBuffer method")
            goto skip0
        --! can't really use this cause it's for newer lua versions
        --[[elseif debug.getinfo(object.blitToBuffer,"u").nparams ~= 1 then
            table.insert(toBeRemoved,i)
            goto skip0]]
        end

        renderIndex = i
        xpcall(
            object.blitToBuffer,
            handleError,
            object,
            buffer
        )
        ::skip0::
    end
    for i=#toBeRemoved,1,-1 do
        --remove objects that were scheduled to be removed cause of some issue with them
        table.remove(self.objects,toBeRemoved[i])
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