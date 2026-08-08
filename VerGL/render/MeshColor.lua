MeshColor = {}
MeshColor.__index = MeshColor

function MeshColor:new(...)
    local inputs = {...}

    if #inputs == 0 then error("must have at least one input arg") end

    for i=1,#inputs do
        if type(inputs[i]) ~= "number" then error("arg "..i.." is not a color value") end
    end

    local obj = {}

    obj.colors = inputs
    obj.currentIndex = 1

    setmetatable(obj, self)
    self.__index = self
    return obj
end

function MeshColor:getNextColor()
    local color = self.colors[self.currentIndex]

    if self.currentIndex == #self.colors and #self.colors > 1 then
        self.currentIndex = 1 --only do this if we actually have to reassign the value
    elseif #self.colors > 1 then
        self.currentIndex = self.currentIndex + 1
    end

    return color
end

function MeshColor:getColor(index)
    if index < 1 then error("index can not be lower than 1")
    elseif index > #self.colors then error("index out of bounds for color palette")
    end

    return self.colors[index]
end

--pre made ones
MeshColors = {}

MeshColors.MISSING = MeshColor:new(colors.magenta,colors.gray)

MeshColors.WHITE = MeshColor:new(colors.white,colors.lightGray)
MeshColors.MAGENTA = MeshColor:new(colors.magenta,colors.pink,colors.purple)
MeshColors.BLUE = MeshColor:new(colors.blue,colors.cyan,colors.lightBlue)
MeshColors.YELLOW = MeshColor:new(colors.yellow,colors.orange)
MeshColors.GREEN = MeshColor:new(colors.green,colors.lime)
MeshColors.GRAY = MeshColor:new(colors.gray,colors.lightGray)
MeshColors.BROWN = MeshColor:new(colors.brown,colors.orange)
MeshColors.RED = MeshColor:new(colors.red,colors.orange)
MeshColors.BLACK = MeshColor:new(colors.black,colors.gray)

MeshColors.RAINBOW = MeshColor:new(
    colors.red,
    colors.orange,
    colors.yellow,
    colors.lime,
    colors.green,
    colors.cyan,
    colors.blue,
    colors.lightBlue,
    colors.pink,
    colors.magenta,
    colors.purple
)