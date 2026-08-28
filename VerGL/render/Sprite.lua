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

require(findPackage(mountPath,"CollisionShape"))
require(findPackage(mountPath,"ColorMatrix"))

Sprite = {}
Sprite.__index = Sprite

local id = 0

local colorTable = {}
colorTable["0"] = colors.white
colorTable["1"] = colors.orange
colorTable["2"] = colors.magenta
colorTable["3"] = colors.lightBlue
colorTable["4"] = colors.yellow
colorTable["5"] = colors.lime
colorTable["6"] = colors.pink
colorTable["7"] = colors.gray
colorTable["8"] = colors.lightGray
colorTable["9"] = colors.cyan
colorTable["a"] = colors.purple
colorTable["b"] = colors.blue
colorTable["c"] = colors.brown
colorTable["d"] = colors.green
colorTable["e"] = colors.red
colorTable["f"] = colors.black

local function getColor(letter)
    local colorOut = colorTable[letter]
    if colorOut then return colorOut end
    return nil
end

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

function Sprite:new(pos, img)
    local obj = {}

    if not pos then
        obj.pos = Vector2:new(0,0)
    elseif getmetatable(pos) ~= Vector2.getMetatable() then
        obj.pos = Vector2:new(0,0)
    else obj.pos = pos:floor() end

    if not img then
        obj.img = ColorMatrix:new0()
    elseif getmetatable(img) ~= ColorMatrix then
        obj.img = ColorMatrix:new0()
    else obj.img = img end

    obj.id = id --identifier to be able to find the object
    obj.type = "sprite"

    obj.nativeCollision = CollisionShape:new()
    obj.renderCollision = false
    obj.boxOrOutline = false
    obj.collisionColors = {colors.red,colors.green,colors.blue}

    id = id + 1

    setmetatable(obj, self)
    return obj
end

function Sprite:getPos()
    return self.pos:copy()
end

function Sprite:setPos(pos)
    if not pos then error("given position is nil")
    elseif getmetatable(pos) ~= Vector2.getMetatable() then error("given position is not a instance of Vector2")
    end
    self.pos = pos:floor()
    self.nativeCollision:setPos(self.pos)
end

function Sprite:getImg()
    return self.img
end

function Sprite:setImg(img)
    if not img then error("parsed image is nil")
    elseif getmetatable(img) ~= ColorMatrix then error("parsed image is not a ColorMatrix") end

    self.img = img
end

--load/save sys
function Sprite:loadImg(src, matrixWidth, matrixHeight)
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

    self.img = ColorMatrix:new1(imgMtx,matrixWidth,matrixHeight)
end

function Sprite:toJson(isCompact,indents)
    local parser = JsonParser:new()

    parser:putValue("pos",{self.pos.x,self.pos.y})
    parser:putValue("img",self.img)
    parser:putValue("collisionShape",self.nativeCollision)

    return parser:toJson(isCompact,indents)
end

function Sprite:getNativeCollisionShape()
    return self.nativeCollision
end

function Sprite:addCollider(top,bottom)
    return self.nativeCollision:addCollider(Collider:new2D(self.pos,top,bottom))
end

function Sprite:removeCollider(index)
    return self.nativeCollision:removeCollider(index)
end

function Sprite:isCollidingWithPoint(vector)
    return self.nativeCollision:isCollidingWithPoint(vector)
end

function Sprite:isCollidingWithCollider(collider)
    return self.nativeCollision:isCollidingWithCollider(collider)
end

function Sprite:isCollidingWithCollisionShape(shape)
    return self.nativeCollision:isCollidingWithCollisionShape(shape)
end

function Sprite:isCollidingWithObject(collidingObj)
    if type(collidingObj) ~= "table" then error("collidingObj is not a object")
    elseif type(collidingObj.getNativeCollisionShape) ~= "function" then error("collidingObj does not have a native collision shape")
    end

    local shape = collidingObj:getNativeCollisionShape()
    if not validateObj(shape,CollisionShape) then error("collidingObj does not return a CollisionShape from getNativeCollisionShape") end

    return self:isCollidingWithCollisionShape(shape)
end

function Sprite:renderNativeCollision(renderCollision,renderOutline,color)
    self.renderCollision = renderCollision
    self.boxOrOutline = renderOutline
    if type(color) == "table" then self.collisionColors = color
    elseif type(color) == "number" then self.collisionColors = {color}
    end
end

function Sprite:blitToBuffer(buffer)
    local width, height = buffer:getSize()

    local imgWidth, imgHeight = self.img:getSize()
    local img = self.img:getMatrix()

    local realX, realY, pixel
    for i = 1,imgWidth do

        realX = self.pos.x+i
        --check if the real x coord is even visible
        if realX < 1 then goto skip0
        elseif realX > width then break
        --make sure that the image even has a column for this coord
        elseif type(img[i]) ~= "table" then goto skip0 end

        for j = 1,imgHeight do

            realY = self.pos.y+j
            --check if the real y coord is even visible
            if realY < 1 then goto skip1
            elseif realY > height then break end

            --make sure that only parts that have a pixel color get overridden
            pixel = img[i][j]
            if type(pixel) == "number" then
                buffer:blit(realX,realY,pixel,nil," ") --set background color for the pixel at the right x and y
            end
            ::skip1::
        end
        ::skip0::
    end

    --render the native collision shape if told to
    if self.renderCollision then
        if self.boxOrOutline then
            self.nativeCollision:renderOutlines(buffer,self.collisionColors)
        else
            self.nativeCollision:renderBoxes(buffer,self.collisionColors)
        end
    end
end

function Sprite:__eq(other)
    if getmetatable(other) ~= Sprite then return false end
    return (self.id == other.id) and (other.type == "sprite")
end