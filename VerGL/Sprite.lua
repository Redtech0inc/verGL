Sprite = {}
Sprite.__index = Sprite

local id = 0

function Sprite:new(x, y, img)
    local obj = {}

    obj.x = x or 1
    obj.y = y or 1

    obj.img = img or {{}}

    obj.id = id --identifier to be able to find the object

    id = id + 1

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Sprite:getX()
    return self.x
end

function Sprite:setX(x)
    self.x = x or 1
end

function Sprite:getY()
    return self.y
end

function Sprite:setY(y)
    self.y = y or 1
end

function Sprite:getImg()
    return self.img
end

function Sprite:setImg(img)
    self.img = img or {{}}
end

function Sprite:blitToBuffer(buffer)
    local width, height = buffer:getWidth(), buffer:getHeight()
    local realX, realY
    for i = 1,#self.img do
        realX = self.x+i-1

        --check if the real x coord is even visible
        if realX < 1 then goto skip0
        elseif realX > width then break end
        for j = 1,#self.img[i] do
            realY = self.y+j-1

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
    return self.id == other.id
end