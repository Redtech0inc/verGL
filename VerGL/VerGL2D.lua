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
    elseif getmetatable(window) ~= getmetatable(VerGLWindow) then error("provided window is not instance of VerGLWindow") end

    obj.window = window
    obj.objects = {}

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function VerGL2D:new1(x,y,width,height,peripheral,normColor,normTxtColor)
    local obj = {}
    
    obj.window = VerGLWindow:new(x,y,width,height,peripheral,normColor,normTxtColor)
    obj.objects = {}

    setmetatable(obj, self)
    self.__index = self
    return obj
end


function VerGL2D:getWindow()
    return self.window
end

function VerGL2D:addRenderableObject0(object)
    if not object then error("parsed object is nil")
    elseif type(object.blitToBuffer) ~= "function" then error("parsed object does not have a blitToBuffer method") end

    table.insert(self.objects,object)
end

function VerGL2D:addRenderableObject1(object,priority)
    if not object then error("parsed object is nil")
    elseif type(object.blitToBuffer) ~= "function" then error("parsed object does not have a blitToBuffer method") end

    priority = math.abs(priority)

    table.insert(self.objects,priority,object)
end

function VerGL2D:removeRenderableObject(object)
    if not object then error("parsed object is nil") end

    for i=1,#self.objects do
        if object == self.objects[i] then
            table.remove(self.objects,i)
            return true --found & removed it
        end
    end
    return false --couldn't find it
end

function VerGL2D:changePriority(object,newPriority)
    self:removeRenderableObject(object) --remove the reference's old placement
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
    local toBeRemoved, itemsRemoved = {}, 0

    local buffer = self.window:getBuffer()
    for i=1,#self.objects do
        object = self.objects[i]

        if not object then -- schedule remove & skip cause object is nil
            table.insert(toBeRemoved,i)
            goto skip0
        elseif type(object.blitToBuffer) ~= "function" then --if the object does not contain a function under the name blitToBuffer we skip this iteration
            table.insert(toBeRemoved,i)
            goto skip0
        --! can't really use this cause it's for newer lua versions
        --[[elseif debug.getinfo(object.blitToBuffer,"u").nparams ~= 1 then
            table.insert(toBeRemoved,i)
            goto skip0]]
        end

        object:blitToBuffer(buffer)
        ::skip0::
    end
    for j=1,#toBeRemoved do
        --remove objects that were scheduled to be removed and offset the index each time you remove a item to account for the removed item
        table.remove(self.objects,toBeRemoved[j]-itemsRemoved)
    end
end

function VerGL2D:flipBuffer()
    self.window:flipBuffer()
end