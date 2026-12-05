--#include Helpers.lua

JsonArray = {}
JsonArray.__index = JsonArray

local function parseTableJA(table,len,isCompact,indents)
    local output = "["

    local indentationStr = (_TAB_STR):rep(indents)

    for i=1,len do
        if not isCompact then output = output.."\n"..indentationStr end
        local value = table[i]

        if type(value) == "function" then

            local result = value(isCompact,indents+1)
            if validateObj(result,JsonParser) then output = output..result:toJson(isCompact,indents+1)
            elseif validateObj(result,JsonArray) then output = output..result:toJson(isCompact,indents+1)
            else output = output..tostring(result)
            end

        elseif type(value) == "table" then
            if type(value.toJson) == "function" then

                local result = value:toJson(isCompact,indents+1)
                if validateObj(result,JsonParser) then output = output..result:toJson(isCompact,indents+1)
                elseif validateObj(result,JsonArray) then output = output..result:toJson(isCompact,indents+1)
                else output = output..tostring(result)
                end

            else output = output..parseTableJA(value, #value, isCompact, indents+1)
            end
        else output = output..toJsonStyleString(value)
        end
        if i < len then output = output.."," end
    end
    if not isCompact then
        output = output.."\n"
        if indents > 1 then
            output = output..(_TAB_STR):rep(indents-1)
        end
    end

    return output.."]"
end

---creates a new JsonArray object
---@param table table|nil values you want to be in the array, empty by default
---@param len number|nil the length of the array must be equal or greater than the length of the given table, `#table` by default
---@return JsonArray array a new JsonArray object with the given values already inside
---@see JsonParser JsonParser a class to manage turning values into a valid json format
function JsonArray:new(table,len)
    local obj = {}

    if type(table) ~= "table" then table = {} end

    if type(len) ~= "number" then len = #table
    elseif len<0 or len<#table then len = #table
    end

    obj.table = table
    obj.len = len

    setmetatable(obj, self)
    return obj
end

---adds a value to the top of the array
---@param value any the value you want to add
function JsonArray:push(value)
    self.len = self.len+1
    self.table[self.len] = value
end

---retrieves the last value from the array and clears its position
---@return any value the top value in the array
function JsonArray:pop()
    local value = self.table[self.len]
    self.table[self.len] = nil
    self.len = self.len-1
    return value
end

---resets the array
function JsonArray:clear()
    self.table = {}
    self.len = 0
end

---turns this JsonArray's content into a formatted json string
---@param isCompact boolean if `true` will compact the json string into 1 line
---@param indents number the amount of tabs used for formatting (only used if not set to compact)
---@return string jsonStr the formatted json version of this JsonArray's content
---@see JsonParser JsonParser a class to manage turning values into a valid json format
function JsonArray:toJson(isCompact,indents)
    if type(indents) ~= "number" then indents = 1
    elseif indents < 1 then indents = 1
    end

    return parseTableJA(self.table,self.len,isCompact,indents)
end