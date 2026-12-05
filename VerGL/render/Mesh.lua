--#include MeshColor.lua
--#include Polygon.lua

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
            table.insert(output[currentObjIndex].v,line:sub(3)) --chop off the 'v' and the space
        elseif indicator == "f " then
            table.insert(output[currentObjIndex].f,line:sub(3)) --chop off the 'f' and the space
        end
    end

    return output
end

function Mesh:new0()
    local obj = {}

    obj.polygons = {}
    obj.color = MeshColors.MISSING

    setmetatable(obj, self)
    return obj
end

function Mesh:new1(...)
    local polygons = {...}

    local obj = {}

    obj.color = MeshColors.MISSING

    --validate all polys
    for i=1,#polygons do
        if not validateObj(polygons[i],Polygon) then error("polygons "..i.." is not a Polygon object") end
    end

    obj.polygons = polygons

    setmetatable(obj, self)
    return obj
end

function Mesh:addPoly(polygon)
    if not validateObj(polygon,Polygon) then error("polygon is not a Polygon object") end

    self.polygons[#self.polygons] = polygon

    return #self.polygons
end

function Mesh:removePoly(index)
    if index < 1 then error("index can not be smaller than 1")
    elseif index > #self.polygons then error("index "..index.." is out of bounds for polygons")
    end
    table.remove(self.polygons,index)
end

function Mesh:setColor(meshColor)
    if not validateObj(meshColor,MeshColor) then error("meshColor is not a MeshColor object") end
    self.color = meshColor
end

function Mesh:loadObj(path)
    path = tostring(path)
    if not fs.exists(path) then error("file '"..path.."' does not exist") end

    local objLines = cutObjFile(path)

    local meshes = {}

    --create vertices
    local vertices = {}

    local v, f
    local x, y, z
    local faces, line, polyVectors
    for i=1,#objLines do
        v = objLines[i].v
        f = objLines[i].f

        for j=1,#v do
            line = v[j]

            x, y, z = line:match("^(%S+)%s+(%S+)%s+(%S+)")

            table.insert(vertices,Vector3.new(tonumber(x),tonumber(y),tonumber(z)))
        end

        --create triangles(faces)
        faces = {}
        for j=1,#f do
            line = f[j]

            polyVectors = {}
            for index in line:gmatch("%S+") do
                polyVectors[#polyVectors+1] = vertices[tonumber(index:match("^(%d+)"))] or Vector3.new()
            end

            faces[#faces+1] = Polygon:new1(polyVectors)
        end
        meshes[#meshes+1] = Mesh:new1(table.unpack(faces))
    end
    --file:close()
    return meshes
end

function Mesh:manualProject(projMat)
    local outputTriangles = {}
    for i=1,#self.polygons do
        outputTriangles[i] = self.polygons[i]:project(projMat)
    end

    local newMesh = {}
    newMesh.polygons = outputTriangles
    newMesh.color = self.color
    newMesh.polyCols = self.polyCols

    setmetatable(newMesh, Mesh)
    return newMesh
end

function Mesh:drawFrame(projMat,buffer)
    if not validateObj(projMat,Matrix4x4) then error("projMat is not a Matrix4x4 object") end

    local projTri
    for i=1,#self.polygons do
        projTri = self.polygons[i]:project(projMat)
        projTri:drawFrame(buffer, self.color:getColor(i))
    end
end

--* add filling(shading but well no shading) in the future