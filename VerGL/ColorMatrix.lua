ColorMatrix = {}
ColorMatrix.__index = ColorMatrix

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

    obj.mtx = {}

    local subTable
    for i = 1,obj.width do
        subTable = matrix[i]
        if type(subTable) == "table" then

            if type(obj.mtx[i]) ~= "table" then
                obj.mtx[i] = {}
            end

            for j = 1,obj.height do
                obj.mtx[i][j] = matrix[i][j]
            end
        end
    end

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function ColorMatrix:setMatrix0(mtx)
    if self.width == 0 or self.height == 0 then return end

    if type(mtx) ~= "table" then error("parsed argument is not a table") end

    self.mtx = {}

    local subTable
    for i = 1,self.width do
        subTable = mtx[i]
        if type(subTable) == "table" then

            if type(self.mtx[i]) ~= "table" then
                self.mtx[i] = {}
            end

            for j = 1,self.height do
                self.mtx[i][j] = mtx[i][j]
            end
        end
    end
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

function ColorMatrix:getMatrix() --!use for read only writing will result in changes to data
    return self.mtx
end