local hexToColor = {}
hexToColor["0"] = colors.white
hexToColor["1"] = colors.orange
hexToColor["2"] = colors.magenta
hexToColor["3"] = colors.lightBlue
hexToColor["4"] = colors.yellow
hexToColor["5"] = colors.lime
hexToColor["6"] = colors.pink
hexToColor["7"] = colors.gray
hexToColor["8"] = colors.lightGray
hexToColor["9"] = colors.cyan
hexToColor["a"] = colors.purple
hexToColor["b"] = colors.blue
hexToColor["c"] = colors.brown
hexToColor["d"] = colors.green
hexToColor["e"] = colors.red
hexToColor["f"] = colors.black
hexToColor["r"] = true
local colorToHex = {}
colorToHex[colors.white] = "0"
colorToHex[colors.orange] = "1"
colorToHex[colors.magenta] = "2"
colorToHex[colors.lightBlue] = "3"
colorToHex[colors.yellow] = "4"
colorToHex[colors.lime] = "5"
colorToHex[colors.pink] = "6"
colorToHex[colors.gray] = "7"
colorToHex[colors.lightGray] = "8"
colorToHex[colors.cyan] = "9"
colorToHex[colors.purple] = "a"
colorToHex[colors.blue] = "b"
colorToHex[colors.brown] = "c"
colorToHex[colors.green] = "d"
colorToHex[colors.red] = "e"
colorToHex[colors.black] = "f"

local function getColor(letter)
    local colorOut = hexToColor[letter]
    if colorOut then return colorOut end
    return nil
end

local function toJsonStyleString(value)
    if type(value) == "nil" then return "null"
    elseif type(value)=="string" or type(value)=="thread" or type(value)=="userdata" then return "\""..tostring(value).."\"" end --treat all data types that we can't really process down below as a string by default
    return tostring(value)
end

local function isColor(value)
    return type(colorToHex[value]) == "string"
end

local function validateObj(obj,metatable)
    if type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

local function toboolean(value)
    if value then return true end
    return false
end