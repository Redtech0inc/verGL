--#include Helpers.lua

JsonArray = {}
JsonArray.__index = JsonArray

local function parseTableJA(table,len,isCompact,indents)
    local output = "["

    local indentationStr = ("    "):rep(indents)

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
            output = output..("    "):rep(indents-1)
        end
    end

    return output.."]"
end

function JsonArray:new(table,len)
    local obj = {}

    if type(table) ~= "table" then table = {} end

    if type(len) ~= "number" then len = #table
    elseif len<0 then len = #table
    end

    obj.table = table
    obj.len = len

    setmetatable(obj, self)
    return obj
end

function JsonArray:push(value)
    self.len = self.len+1
    self.table[self.len] = value
end

function JsonArray:pop()
    self.table[self.len] = nil
    self.len = self.len-1
end

function JsonArray:clear()
    self.table = {}
    self.len = 0
end

function JsonArray:toJson(isCompact,indents)
    if type(indents) ~= "number" then indents = 1
    elseif indents < 1 then indents = 1
    end

<<<<<<< HEAD
    return parseTableJA(self.table,self.len,isCompact,indents)
end
=======
    return parseTable(self.table,self.len,isCompact,indents)
end
>>>>>>> 060ef418e70401603b308c788c74ce84e75544f8
