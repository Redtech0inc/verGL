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
    local file,filePath,finalPath
    for i=1,#files do
        file = files[i]
        if #startDir == 0 then
            filePath = startDir..file
        else
            filePath = startDir.."/"..file
        end
        if file == targetFile then --target file is right here in this directory
            return filePath
        elseif fs.isDir(filePath) then
            finalPath = recursiveSearch(filePath, targetFile)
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

function Mesh:new0()
    local obj = {}

    obj.triangles = {}
    obj.color = MeshColors.MISSING

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Mesh:new1(...)
    local triangles = {...}

    --validate all triangles
    for i=1,#triangles do
        if not validateObj(triangles[i],Triangle) then error("triangle "..i.." is not a Triangle object") end
    end

    local obj = {}

    obj.triangles = triangles
    obj.color = MeshColors.MISSING

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Mesh:addTri(triangle)
    if not validateObj(triangle,Triangle) then error("triangle is not a Triangle object") end 
    self.triangles[#self.triangles+1] = triangle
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

function Mesh:manualProject(projMat)
    local outputTriangles = {}
    for i=1,#self.triangles do
        outputTriangles[i] = self.triangles[i]:project(projMat)
    end
    local newMesh = Mesh:new1(table.unpack(outputTriangles))
    newMesh.color = self.color
    return newMesh
end

function Mesh:drawFrame(projMat,buffer)
    if not validateObj(projMat,Matrix4x4) then error("projMat is not a Matrix4x4 object") end

    local projTri
    for i=1,#self.triangles do
        projTri = self.triangles[i]:project(projMat)
        projTri:drawFrame(buffer, self.color:getNextColor())
    end
end

--* add filling(shading but well no shading) in the future