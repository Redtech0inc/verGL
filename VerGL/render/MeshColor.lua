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
    index = (index-1) % #self.colors --subtract so that the modulo operator works

    index = index + 1 --then add 1 to go back to lua tables

    return self.colors[index]
end

function MeshColor:getSize()
    return #self.colors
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