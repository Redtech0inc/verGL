local mountPath = shell.getRunningProgram()
local pathDiv = string.find(mountPath,"/",nil,true)
if pathDiv == nil then
    require("VerGL/Vector2")
else
    mountPath = string.sub(mountPath,1,pathDiv)
    if mountPath == "rom/" then mountPath = "" end
    require(mountPath.."VerGL/Vector2")
end

Sprite = {}
Sprite.__index = Sprite

local id = 0

function Sprite:new(pos, img)
    local obj = {}

    obj.pos = pos or Vector2:new(0,0)
    --if getmetatable(pos) ~= getmetatable(Vector2) then error("given position is not a instance of Vector2") end

    obj.img = img or {{}}

    obj.id = id --identifier to be able to find the object
    obj.type = "sprite"

    id = id + 1

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Sprite:getPos()
    return self.pos
end

function Sprite:setPos(pos)
    if not pos then error("given position is nil")
    --elseif getmetatable(pos) ~= getmetatable(Vector2) then error("given position is not a instance of Vector2")
    end
    self.pos = pos
end

function Sprite:getImg()
    return self.img
end

function Sprite:setImg(img)
    self.img = img or {{}}
end

function Sprite:blitToBuffer(buffer)
    local width, height = buffer:getSize()
    local realX, realY
    for i = 1,#self.img do

        realX = self.pos.x+i
        --check if the real x coord is even visible
        if realX < 1 then goto skip0
        elseif realX > width then break end

        for j = 1,#self.img[i] do

            realY = self.pos.y+j
            --check if the real y coord is even visible
            if realY < 1 then goto skip1
            elseif realY > height then break end

            buffer:blit(realX,realY,self.img[i][j],nil," ") --set background color for the pixel at the right x and y
            ::skip1::
        end
        ::skip0::
    end
end

function Sprite:__eq(other)
    if getmetatable(other) ~= Sprite.__index then return false end
    return (self.id == other.id) and (other.type == "sprite")
end