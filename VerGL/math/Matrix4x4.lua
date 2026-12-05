Matrix4x4 = {}
Matrix4x4.__index = Matrix4x4

local function clampCoords(x,y)
    --check boundaries and convert to lua table index
    if x>3 then
        x = 4
    elseif x<0 then
        x = 1
    else
        x = x+1
    end
    --repeat the same for y
    if y>3 then
        y = 4
    elseif y<0 then
        y = 1
    else
        y = y+1
    end

    return x,y
end

---creates a new empty matrix
---@return Matrix4x4 matrix a 4 by 4 matrix with every coordinate pair from (0|0) to (3|3) being 0
function Matrix4x4:new()
    local obj = {}

    obj.mtx = {
        {0,0,0,0},
        {0,0,0,0},
        {0,0,0,0},
        {0,0,0,0}
    }

    setmetatable(obj, self)
    return obj
end

---creates a new projection matrix
---@param aspect number the width to height ratio
---@param fovRad number the horizontal field of view in radiants (most use `1.57079632679 = 90°`)
---@param zNear number the position of the close clipping plane/canvas
---@param zFar number the position of the far clipping plane
---@return Matrix4x4 projMat a matrix used for projection
function Matrix4x4:newProjMat0(aspect,fovRad,zNear,zFar)
    local obj = {}

    --each sub-table is one column of the matrix since first x then y
    obj.mtx = {
        {1/(aspect*math.tan(fovRad/2)),0,0,0},
        {0,1/math.tan(fovRad/2),0,0},
        {0,0,(-(zFar+zNear)/(zNear-zFar)),-1},
        {0,0,((-2*zFar*zNear)/(zNear-zFar)),0}
    }

    setmetatable(obj, self)
    return obj
end

---creates a new projection matrix
---@param aspect number the width to height ratio
---@param fovDeg number the horizontal field of view in degrees (most use `90°`)
---@param zNear number the position of the close clipping plane/canvas
---@param zFar number the position of the far clipping plane
---@return Matrix4x4 projMat a matrix used for projection
function Matrix4x4:newProjMat1(aspect,fovDeg,zNear,zFar)
    local fovRad = math.rad(fovDeg)
    return Matrix4x4:newProjMat0(aspect,fovRad,zNear,zFar)
end

---creates a new projection matrix
---@param width number the width of your screen/canvas
---@param height number the height of your screen/canvas
---@param fovRad number the horizontal field of view in radiants (most use `1.57079632679 = 90°`)
---@param zNear number the position of the close clipping plane/canvas
---@param zFar number the position of the far clipping plane
---@return Matrix4x4 projMat a matrix used for projection
function Matrix4x4:newProjMat2(width,height,fovRad,zNear,zFar)
    local aspect = width/height
    return Matrix4x4:newProjMat0(aspect,fovRad,zNear,zFar)
end

---creates a new projection matrix
---@param width number the width of your screen/canvas
---@param height number the height of your screen/canvas
---@param fovDeg number the horizontal field of view in degrees (most use `90°`)
---@param zNear number the position of the close clipping plane/canvas
---@param zFar number the position of the far clipping plane
---@return Matrix4x4 projMat a matrix used for projection
function Matrix4x4:newProjMat3(width,height,fovDeg,zNear,zFar)
    local aspect = width/height
    local fovRad = math.rad(fovDeg)
    return Matrix4x4:newProjMat0(aspect,fovRad,zNear,zFar)
end

---sets a field in the matrix at the given coordinate
---@param x number the mathematical x coordinate in the matrix (will be clamped to a value betweene 0 and 3)
---@param y number the mathematical y coordinate in the matrix (will be clamped to a value betweene 0 and 3)
---@param value number the value you want the field to have
function Matrix4x4:set(x,y,value)
    if type(x) ~= "number" or type(y) ~= "number" then error("given coords are not numbers")
    elseif type(value) ~= "number" then error("value must be a number")
    end

    x,y = clampCoords(x,y)

    self.mtx[y][x] = value
end

---retrieves a field in the matrix at the given coordinate
---@param x number the mathematical x coordinate in the matrix (will be clamped to a value betweene 0 and 3)
---@param y number the mathematical y coordinate in the matrix (will be clamped to a value betweene 0 and 3)
---@return number value the value that field has
function Matrix4x4:get(x,y)
    if type(x) ~= "number" or type(y) ~= "number" then error("given coords are not numbers") end

    x,y = clampCoords(x,y)

    return self.mtx[y][x]
end

---does a matrix multiplication with the given values
---@param x number the number to multiply the 1st row with
---@param y number the number to multiply the 2nd row with
---@param z number the number to multiply the 3th row with
---@param w number the number to multiply the 4th row with
---@return table result a table with `[1]` result of `x`, `[2]` result of `y`, `[3]` result of `z` and `[4]` result of `w`
function Matrix4x4:multiply(x,y,z,w)
    if type(x) ~= "number"  then error("x is not a number")
    elseif type(y) ~= "number" then error("y is not a number")
    elseif type(z) ~= "number" then error("z is not a number")
    elseif type(w) ~= "number" then error("w is not a number")
    end

    local input = {x,y,z,w}
    local output = {0,0,0,0} --default at origin

    local result
    for i=1,4 do --use a for loop so i is your column to use
        result = 0
        for j=1,4 do
            result = result + (input[j] * self.mtx[i][j]) --use brackets to enforce pemdas
        end
        output[i] = result
    end
    return output
end

---does a matrix multiplication with another Matrix4x4
---@param other Matrix4x4 the other matrix
---@return Matrix4x4 matrix the resulting matrix
function Matrix4x4:multiplyMatrix(other)
    local result = Matrix4x4:new()

    for row = 1, 4 do
        for col = 1, 4 do
            local value = 0

            for k = 1, 4 do
                value = value + self.mtx[k][row] * other.mtx[col][k]
            end

            result.mtx[col][row] = value --i can directly access it since i'am the vendor
        end
    end

    return result
end