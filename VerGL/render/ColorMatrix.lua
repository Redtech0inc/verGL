--#include ../utils/Helpers.lua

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

---this method creates a new ColorMatrix object
---@return ColorMatrix colorMatrixObj an empty ColorMatrix object
function ColorMatrix:new0()
    return ColorMatrix:new1({{}},0,0)
end

---this method creates a new ColorMatrix object
---@param matrix table a matrix consisting of color values
---@param width number this is the width of the given matrix
---@param height number this is the height of the given matrix
---@return ColorMatrix colorMatrixObj a ColorMatrix object containing the given matrix
---@warn the width and height should accord to the matrix's size to render properly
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

---this method creates a ColorMatrix consisting of one straight color
---@param color number the color you want the matrix to be
---@param width number the width of the ColorMatrix
---@param height number the height of the ColorMatrix
---@return ColorMatrix colorMatrixObj a ColorMatrix consisting of the given color
function ColorMatrix:new2(color,width,height)
    local obj = {}

    obj.mtx = {}

    if type(width) ~= "number" then width = 0
    elseif width < 0 then width = 0
    else width = math.floor(width) end

    if type(height) ~= "number" then height = 0
    elseif height < 0 then height = 0
    else height = math.floor(height) end

    if not isColor(color) then color = colors.white end

    obj.width = width
    obj.height = height

    for i=1,width do
        obj.mtx[i] = {}
        for j=1,height do
            obj.mtx[i][j] = color
        end
    end

    setmetatable(obj, self)
    return obj
end

---this method loads and nfp
---@param src string the absolute path of the nfp
---@param matrixWidth number|nil the width of the matrix (will be increased if needed)
---@param matrixHeight number|nil the height of the matrix (will be increased if needed)
function ColorMatrix:loadImg(src, matrixWidth, matrixHeight)
    if not fs.exists(src) then error(src.." is not an existing nfp file") end

    if type(matrixWidth) ~= "number" then matrixWidth = 1
    else matrixWidth = math.floor(matrixWidth) end
    if type(matrixHeight) ~= "number" then matrixHeight = 1
    else matrixHeight = math.floor(matrixHeight) end


    local reqWidth, reqHeight = 0, 0

    local fileMtx = {}

    --!keep in mind that file MATRIX width becomes height and file MATRIX height becomes width due to output[y][x] = input[x][y]
    for line in io.lines(src) do

        if #line > reqWidth then reqWidth = #line end --set the minimum width to the length if it is bigger than the previous minimum width
        reqHeight = reqHeight + 1 --increase minimum hight for every line we encounter

        fileMtx[reqHeight] = {}
        for i=1,#line do
            local color = getColor(line:sub(i,i))
            if color then
                fileMtx[reqHeight][i] = color
            end
        end
    end

    if #fileMtx == 0 then error("file '"..src.."' is empty") end

    local imgMtx = {}

    for i=1,reqWidth do
        imgMtx[i] = {}
        for j=1,reqHeight do
            imgMtx[i][j] = fileMtx[j][i]
        end
    end

    if matrixWidth < reqWidth then matrixWidth = reqWidth end
    if matrixHeight < reqHeight then matrixHeight = reqHeight end

    return ColorMatrix:new1(imgMtx,matrixWidth,matrixHeight)
end

---this method lets you set the matrix
---@param mtx table a matrix consisting of color values
function ColorMatrix:setMatrix0(mtx)
    if self.width == 0 or self.height == 0 then return end

    if type(mtx) ~= "table" then error("parsed argument is not a table") end

    self.mtx = copyMatrix(mtx,self.width,self.height)
end

---this method lets you set the matrix and size
---@param mtx table a matrix consisting of color values
---@param width number this is the width of the given matrix
---@param height number this is the height of the given matrix
---@warn the width and height should accord to the matrix's size to render properly
function ColorMatrix:setMatrix1(mtx,width,height)
    if type(width) ~= "number" then width = 0
    elseif width < 0 then width = 0 end
    if type(height) ~= "number" then height = 0
    elseif height < 0 then height = 0 end

    self.width = width
    self.height = height

    self:setMatrix0(mtx)
end

---this method lets you set the width
---@param width number the new width
---@warn the width should be larger or the same as of the matrix to render properly
function ColorMatrix:setWidth(width)
    if type(width) ~= "number" then width = 0
    elseif width < 0 then width = 0 end

    self.width = width
end

---this method retrieves the width
---@return number width the width of the matrix
function ColorMatrix:getWidth()
    return self.width
end

---this method lets you set the height
---@param height number the new height
---@warn the height should be larger or the same as of the matrix to render properly
function ColorMatrix:setHeight(height)
    if type(height) ~= "number" then height = 0
    elseif height < 0 then height = 0 end

    self.height = height
end

---this method retrieves the height
---@return number height the height of the matrix
function ColorMatrix:getHeight()
    return self.height
end

---this method lets you set the size
---@param width number this is the width of the matrix
---@param height number this is the height of the matrix
---@warn the width and height should accord to the matrix's size to render properly
function ColorMatrix:setSize(width,height)
    if type(width) ~= "number" then width = 0
    elseif width < 0 then width = 0 end
    if type(height) ~= "number" then height = 0
    elseif height < 0 then height = 0 end

    self.width = width
    self.height = height
end

---this method retrieves the size
---@return number width the width of the matrix
---@return number height the height of the matrix
function ColorMatrix:getSize()
    return self.width, self.height
end

---this method lets you cut a smaller ColorMatrix out of the given one
---@param x number the x in the matrix of where to start (negatives allowed)
---@param y number the y in the matrix of where to start (negatives allowed)
---@param width number the width of the cutout matrix
---@param height number the height of the cutout matrix
---@return ColorMatrix cutout the cutout ColorMatrix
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

---this method allows you to merge two ColorMatrices together
---@param colMtx ColorMatrix this is the other matrix
---@param x number the x at which it should merge into this one
---@param y number the y at which it should merge into this one
---@return ColorMatrix mergedColorMatrix the resulting ColorMatrix
function ColorMatrix:merge(colMtx,x,y)
    if not validateObj(colMtx,ColorMatrix) then error("colMtx is not a ColoMatrix object")
    elseif type(x) ~= "number" then error("x is not a number")
    elseif type(y) ~= "number" then error("y is not a number")
    end

    local matrix = {}
    local relX, relY = x+colMtx.width-1, y+colMtx.height-1
    for i=1,self.width do
        matrix[i] = {}
        for j=1,self.height do
            if (i >= x and i <= relX) and (j >= y and j <= relY) then
                matrix[i][j] = colMtx.mtx[(i-x)+1][(j-y)+1]
            else
                matrix[i][j] = self.mtx[i][j]
            end
        end
    end

    return ColorMatrix:new1(matrix,self.width,self.height) --didn't change cause we just added one image over the other
end

---this method retrieves the underlying matrix
---@return table matrix the matrix with color values
function ColorMatrix:getMatrix()
    return copyMatrix(self.mtx,self.width,self.height)
end

---this method serializes a ColorMatrix into json text
---@param isCompact boolean if `true` then the output will be as compact as possible
---@param indents number number of indents used for readable formatting when not compact
---@return string json this is the ColorMatrix serialized in json format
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

---this method reconstructs a ColorMatrix from json data
---@param jsonTbl table this is the unsterilized table from textutils.unserialiseJSON()
---@return ColorMatrix colorMatrixObj this is the json data reconstructed into a ColorMatrix object
function ColorMatrix:fromJson(jsonTbl)
    if type(jsonTbl) ~= "table" then error("jsonTbl is not a table") end
    if type(jsonTbl.width) ~= "number" then jsonTbl.width = 0 end
    if type(jsonTbl.height) ~= "number" then jsonTbl.height = 0 end
    if type(jsonTbl.mtx) ~= "table" then jsonTbl.mtx = {} end

    local width = math.max(math.floor(jsonTbl.width), 0)
    local height = math.max(math.floor(jsonTbl.height), 0)

    local output = {}
    local subTable
    for i=1,width do
        subTable = jsonTbl.mtx[i]
        if type(subTable) == "table" then
            output[i] = {}
            for j=1,height do
                if isColor(subTable[j]) then output[i][j] = subTable[j] end
            end
        end
    end

    return ColorMatrix:new1(output,width,height)
end