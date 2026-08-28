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

require(findPackage(mountPath,"Triangle"))
require(findPackage(mountPath,"MeshColor"))

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

Mesh = {}
Mesh.__index = Mesh

--splice the given lines of a .obj file into per object vertex and face lines
local function cutObjFile(path)

    local output = {}
    local currentObjIndex = 0

    for line in io.lines(path) do
        --use 2 chars to be sure it's 100% the face or vertex definition
        local indicator = line:sub(1,2):lower()

        if indicator == "o " then
            currentObjIndex = currentObjIndex + 1
            output[currentObjIndex] = {v={},f={}}
        elseif indicator == "v " then
            table.insert(output[currentObjIndex].v,line:sub(3,#line)) --chop off the 'v' and the space
        elseif indicator == "f " then
            table.insert(output[currentObjIndex].f,line:sub(3,#line)) --chop off the 'f' and the space
        end
    end

    return output
end

function Mesh:new0()
    local obj = {}

    obj.triangles = {}
    obj.color = MeshColors.MISSING

    setmetatable(obj, self)
    return obj
end

function Mesh:new1(...)
    local triangles = {...}

    local obj = {}

    obj.color = MeshColors.MISSING

    --validate all triangles
    for i=1,#triangles do
        if not validateObj(triangles[i],Triangle) then error("triangle "..i.." is not a Triangle object") end
    end

    obj.triangles = triangles

    setmetatable(obj, self)
    return obj
end

function Mesh:addTri(triangle)
    if not validateObj(triangle,Triangle) then error("triangle is not a Triangle object") end

    self.triangles[#self.triangles] = triangle

    return #self.triangles
end

function Mesh:removeTri(index)
    if index < 1 then error("index can not be smaller than 1")
    elseif index > #self.triangles then error("index "..index.." is out of bounds for triangles")
    end
    table.remove(self.triangles,index)
end

function Mesh:setColor(meshColor)
    if not validateObj(meshColor,MeshColor) then error("meshColor is not a MeshColor object") end
    self.color = meshColor
end

function Mesh:loadObj(path)
    --local file = io.open("consoleDump.log","w")

    path = tostring(path)
    if not fs.exists(path) then error("file '"..path.."' does not exist") end

    local objLines = cutObjFile(path)

    local meshes = {}

    --create vertices
    local vertices = {}

    for i=1,#objLines do
        local v = objLines[i].v
        local f = objLines[i].f

        for j=1,#v do
            local line = v[j]

            local x, y, z = line:match("^(%S+)%s+(%S+)%s+(%S+)")

            table.insert(vertices,Vector3:new(tonumber(x),tonumber(y),tonumber(z)))
        end

        --create triangles(faces)
        local faces = {}
        for j=1,#f do
            local line = f[j]

            local vI1, vI2, vI3 = line:match("^(%S+)%s+(%S+)%s+(%S+)")

            local v1 = vertices[tonumber(vI1:match("^(%d+)"))] or Vector3:new(0,0,0)
            local v2 = vertices[tonumber(vI2:match("^(%d+)"))] or Vector3:new(0,0,0)
            local v3 = vertices[tonumber(vI3:match("^(%d+)"))] or Vector3:new(0,0,0)

            --[[file:write(
                "FACE ",
                i," ",
                j," ",
                vI1," ", vI2," ", vI3,
                "\n"
            )

            file:write(
                "V1 ",
                v1.x," ",
                v1.y," ",
                v1.z,
                "\n"
            )

            file:write(
                "V2 ",
                v2.x," ",
                v2.y," ",
                v2.z,
                "\n"
            )

            file:write(
                "V3 ",
                v3.x," ",
                v3.y," ",
                v3.z,
                "\n"
            )]]

            faces[#faces+1] = Triangle:new(v1, v2, v3)
        end
        meshes[#meshes+1] = Mesh:new1(table.unpack(faces))
    end
    --file:close()
    return meshes
end

function Mesh:manualProject(projMat)
    local outputTriangles = {}
    for i=1,#self.triangles do
        outputTriangles[i] = self.triangles[i]:project(projMat)
    end

    local newMesh = {}
    newMesh.triangles = outputTriangles
    newMesh.color = self.color
    newMesh.triCols = self.triCols

    setmetatable(newMesh, Mesh)
    return newMesh
end

function Mesh:drawFrame(projMat,buffer)
    if not validateObj(projMat,Matrix4x4) then error("projMat is not a Matrix4x4 object") end

    local projTri
    for i=1,#self.triangles do
        projTri = self.triangles[i]:project(projMat)
        projTri:drawFrame(buffer, self.color:getColor(i))
    end
end

--* add filling(shading but well no shading) in the future