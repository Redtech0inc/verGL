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

require(findPackage(mountPath,"VerGLWindow"))
require(findPackage(mountPath, "Mesh"))

VerGL3D = {}
VerGL3D.__index = VerGL3D

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

function VerGL3D:new0(window,projMat)
    local obj = {}

    if not validateObj(window,VerGLWindow) then error("window is not a VerGLWindow object")
    elseif not window:supportsDepth() then error("window must support depth (have a buffer which supports depth)")
    elseif not validateObj(projMat,Matrix4x4) then error("projMat is not a Matrix4x4 object")
    end

    obj.window = window
    obj.projMat = projMat

    obj.render = {
        meshes = {}
    }

    setmetatable(obj, self)
    return obj
end

function VerGL3D:new1(x,y,width,height,zNear,peripheral,normColor,normTxtColor,projMat)
    local obj = {}

    if not validateObj(projMat,Matrix4x4) then error("projMat is not a Matrix4x4 object")
    end

    obj.window = VerGLWindow:new3D(x,y,width,height,zNear,peripheral,normColor,normTxtColor)
    obj.projMat = projMat

    obj.render = {
        meshes = {}
    }

    setmetatable(obj, self)
    return obj
end

