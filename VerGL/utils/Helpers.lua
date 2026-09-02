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
colorTable["r"] = true
local reverseColorTable = {}
reverseColorTable[colors.white] = "0"
reverseColorTable[colors.orange] = "1"
reverseColorTable[colors.magenta] = "2"
reverseColorTable[colors.lightBlue] = "3"
reverseColorTable[colors.yellow] = "4"
reverseColorTable[colors.lime] = "5"
reverseColorTable[colors.pink] = "6"
reverseColorTable[colors.gray] = "7"
reverseColorTable[colors.lightGray] = "8"
reverseColorTable[colors.cyan] = "9"
reverseColorTable[colors.purple] = "a"
reverseColorTable[colors.blue] = "b"
reverseColorTable[colors.brown] = "c"
reverseColorTable[colors.green] = "d"
reverseColorTable[colors.red] = "e"
reverseColorTable[colors.black] = "f"

local function getColor(letter)
    local colorOut = colorTable[letter]
    if colorOut then return colorOut end
    return nil
end

local function toJsonStyleString(value)
    if type(value) == "nil" then return "null"
    elseif type(value)=="string" or type(value)=="thread" or type(value)=="userdata" then return "\""..tostring(value).."\"" end --treat all data types that we can't really process down below as a string by default
    return tostring(value)
end

local function isColor(value)
    return type(reverseColorTable[value]) == "string"
end

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end