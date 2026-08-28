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
    local file,finalPath
    for i=1,#files do
        file = files[i]
        if file == targetFile then --target file is right here in this directory
            return file
        elseif fs.isDir(file) then
            finalPath = recursiveSearch(file, targetFile)
            if finalPath then
                return finalPath:sub(1,#finalPath-4) --chop of the .lua to be requiarable
        end end
    end
    error("could not find file '"..targetFile.."'")
end

local mountPath = shell.dir()
if mountPath == "rom/" then mountPath = "" end

require(findPackage(mountPath,"Vector3"))
require(findPackage(mountPath,"Matrix4x4"))

Triangle = {}
Triangle.__index = Triangle

local function drawLine(v0, v1, buffer, color)
    local x0, y0, z0 = v0.x, v0.y, v0.z
    local x1, y1, z1 = v1.x, v1.y, v1.z

    local dx = math.abs(x1 - x0)
    local sx = x0 < x1 and 1 or -1

    local dy = -math.abs(y1 - y0)
    local sy = y0 < y1 and 1 or -1

    local dz = z1 - z0

    local err = dx + dy

    -- Number of pixels the line travels through.
    local steps = math.max(dx, -dy)

    local step = 0

    while true do
        -- Interpolation factor from 0 -> 1.
        local t

        if steps == 0 then
            t = 0
        else
            t = step / steps
        end

        -- Interpolate depth.
        local z = z0 + dz * t

        buffer:blit(
            x0 + 1,
            y0 + 1,
            color,
            nil,
            nil,
            z
        )

        if x0 == x1 and y0 == y1 then
            break
        end

        local e2 = 2 * err

        if e2 >= dy then
            err = err + dy
            x0 = x0 + sx
        end

        if e2 <= dx then
            err = err + dx
            y0 = y0 + sy
        end

        step = step + 1
    end
end

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

function Triangle:new(vertex1,vertex2,vertex3) --!defined clockwise
    if not validateObj(vertex1,Vector3.getMetatable()) then error("vertex1 is not a Vector3 object")
    elseif not validateObj(vertex2,Vector3.getMetatable()) then error("vertex2 is not a Vector3 object")
    elseif not validateObj(vertex3,Vector3.getMetatable()) then error("vertex3 is not a Vector3 object")
    end

    local obj = {}

    obj.v1 = vertex1
    obj.v2 = vertex2
    obj.v3 = vertex3

    setmetatable(obj, self)
    return obj
end

function Triangle:project(projMat)
    if not validateObj(projMat,Matrix4x4) then error("projMat is not a Matrix4x4 object")
    end

    local projV1, projV2, projV3

    local projT1 = projMat:multiply(
        self.v1.x,
        self.v1.y,
        self.v1.z,
        1
    )

    if projT1[4] == 0 then
        projV1 = Vector3:new(0,0,0) --!can not divide by 0
    else
        --Vector3:new(x1/w1,y1/w1,z1/w1)
        projV1 = Vector3:new(
            projT1[1]/projT1[4],
            projT1[2]/projT1[4],
            projT1[3]/projT1[4]
        )
    end

    local projT2 = projMat:multiply(
        self.v2.x,
        self.v2.y,
        self.v2.z,
        1
    )

    if projT2[4] == 0 then
        projV2 = Vector3:new(0,0,0) --!can not divide by 0
    else
        --Vector3:new(x2/w2,y2/w2,z2/w2)
        projV2 = Vector3:new(
            projT2[1]/projT2[4],
            projT2[2]/projT2[4],
            projT2[3]/projT2[4]
        )
    end

    local projT3 = projMat:multiply(
        self.v3.x,
        self.v3.y,
        self.v3.z,
        1
    )

    if projT3[4] == 0 then
        projV3 = Vector3:new(0,0,0) --!can not divide by 0
    else
        --Vector3:new(x3/w3,y3/w3,z3/w3)
        projV3 = Vector3:new(
            projT3[1]/projT3[4],
            projT3[2]/projT3[4],
            projT3[3]/projT3[4]
        )
    end

    return Triangle:new(projV1,projV2,projV3) --return the projected triangle
end

function Triangle:drawFrame(buffer,color)
    if not buffer:supportsDepth() then error("buffer is not 3D (does not support depth)") end

    local width, height = buffer:getSize()

    --con vert projected coords back into screen coords for the buffer
    --*i can ignore z at this point | edit: no you can't cause of depth so closer renders above further back
    local preFloorV1 = Vector3:new(((self.v1.x+1)/2)*width,((1-self.v1.y)/2)*height,self.v1.z)
    local preFloorV2 = Vector3:new(((self.v2.x+1)/2)*width,((1-self.v2.y)/2)*height,self.v2.z)
    local preFloorV3 = Vector3:new(((self.v3.x+1)/2)*width,((1-self.v3.y)/2)*height,self.v3.z)

    local screenV1 = Vector3:new(math.floor(preFloorV1.x),math.floor(preFloorV1.y),preFloorV1.z)
    local screenV2 = Vector3:new(math.floor(preFloorV2.x),math.floor(preFloorV2.y),preFloorV2.z)
    local screenV3 = Vector3:new(math.floor(preFloorV3.x),math.floor(preFloorV3.y),preFloorV3.z)

    drawLine(
        screenV1, screenV2,
        buffer, color
    )

    drawLine(
        screenV2, screenV3,
        buffer, color
    )

    drawLine(
        screenV3, screenV1,
        buffer, color
    )
end