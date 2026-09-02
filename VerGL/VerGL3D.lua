--#include VerGL2D.lua
--#include render/Mesh.lua

VerGL3D = {}
VerGL3D.__index = VerGL3D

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

