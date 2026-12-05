--#include ../math/Matrix4x4.lua
--#include ../math/Vector3.lua

Polygon = {}
Polygon.__index = Polygon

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

---creates a new Polygon with the given vertices
---@param ... Vector3 a `n` long list of all vertices in side this Polygon
---@return Polygon polygon a polygon connecting vertices[i] with vertices[i+1] ... and vertices[1] with vertices[#vertices]
---@warn must be ordered either clockwise or counterclockwise for drawing algorithm to work
---@see .../math/Vector3 Vector3 a 3 dimensional vector class
function Polygon:new0(...) --!defined clockwise
    local obj = {}
    obj.vertices = {...}

    for i=1,#obj.vertices do
        if not validateObj(obj.vertices[i],Vector3.getMetatable()) then
            error("vertex #"..i.." is not a Vector3 object")
        end
    end

    setmetatable(obj, self)
    return obj
end

---creates a new Polygon with the given vertices
---@param vertices table a `n` long list of all vertices in side this Polygon
---@return Polygon polygon a polygon connecting vertices[i] with vertices[i+1] ... and vertices[1] with vertices[#vertices]
---@warn must be ordered either clockwise or counterclockwise for drawing algorithm to work
---@see .../math/Vector3 Vector3 a 3 dimensional vector class
function Polygon:new1(vertices)
    local obj = {}
    obj.vertices = {}

    for i=1,#vertices do
        if not validateObj(vertices[i],Vector3.getMetatable()) then
            error("vertex #"..i.." is not a Vector3 object")
        else obj.vertices[i] = vertices[i] --can't be nil
        end
    end

    setmetatable(obj, self)
    return obj
end

---projects this polygon
---@param projMat Matrix4x4 the projection matrix used for projecting
---@return Polygon projection the projected version of this Polygon
---@see ../math/Matrix4x4 Matrix4x4 a mathematical matrix class used for projection
function Polygon:project(projMat)
    if not validateObj(projMat,Matrix4x4) then error("projMat is not a Matrix4x4 object")
    end

    local projVertices = {}
    local projected, vertex
    for i=1,#self.vertices do
        vertex = self.vertices[i]

        projected = projMat:multiply(
            vertex.x,
            vertex.y,
            vertex.z,
            1
        )

        if projected[4] == 0 then --!can not divide by 0
            projVertices[i] = Vector3.new(0,0,0)
        else
            --Vector3.new(x/w,y/w,z/w)
            projVertices[i] = Vector3.new(
                projected[1]/projected[4],
                projected[2]/projected[4],
                projected[3]/projected[4]
            )
        end
    end

    return Polygon:new1(projVertices) ---return the projected polygon
end

---draws a wireframe of the polygon in the given buffer
---@param buffer VerGLBuffer|VerGLDepthBuffer|BufferObject the buffer it renders to, can be anything that acts like a buffer (is accepted by VerGLWindow)
---@param color number the color of the wire frame
---@warn should be projected first will look odd otherwise
function Polygon:drawFrame(buffer,color)
    if not buffer:supportsDepth() then error("buffer is not 3D (does not support depth)") end

    local width, height = buffer:getSize()

    --convert projected coords back into screen coords for the buffer
    --*i can ignore z at this point | edit: no you can't cause of depth so closer renders above further back


    local preFloorVector, screenVector, firstScreenVector
    local vertex = self.vertices[1]

    preFloorVector = Vector3.new((vertex.x+1)/2*width, ((1-vertex.y)/2)*height, vertex.z)

    local lastVector = Vector3.new(math.floor(preFloorVector.x),math.floor(preFloorVector.y),preFloorVector.z)

    for i=2,#self.vertices do
        vertex = self.vertices[i]

        preFloorVector = Vector3.new((vertex.x+1)/2*width, ((1-vertex.y)/2)*height, vertex.z)

        screenVector = Vector3.new(math.floor(preFloorVector.x),math.floor(preFloorVector.y),preFloorVector.z)

        drawLine(
            lastVector, screenVector,
            buffer, color
        )

        if not firstScreenVector then firstScreenVector = screenVector end

        lastVector = screenVector
    end

    drawLine( --finish drawing polygon
        lastVector, firstScreenVector,
        buffer, color
    )

    --[[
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
    )]]
end