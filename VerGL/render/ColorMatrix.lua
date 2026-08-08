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
    self.__index = self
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