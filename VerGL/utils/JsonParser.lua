--#include JsonArray.lua

JsonParser = {}
JsonParser.__index = JsonParser

local function parseTable(table,isCompact,indents)
    local output = "["

    local indentationStr = ("    "):rep(indents)

    for i=1,#table do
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

            else output = output..parseTable(value,isCompact,indents+1)
            end
        else output = output..toJsonStyleString(value)
        end
        if i < #table then output = output.."," end
    end
    if not isCompact then
        output = output.."\n"
        if indents > 1 then
            output = output..("    "):rep(indents-1)
        end
    end

    return output.."]"
end

local function tableContains(table,value)
    for i=1,#table do
        if table[i] == value then return true end
    end
    return false
end

function JsonParser:new()
    local obj = {}

    obj.values = {} --name defines key and value defines well, value
    obj.valuesLen = 0
    obj.valueNames = {} --keeps track of all existing names

    setmetatable(obj, self)
    return obj
end

function JsonParser:putValue(key,value)
    if not tableContains(self.valueNames,key) then
        self.valuesLen = self.valuesLen + 1
        table.insert(self.valueNames,key)
    end
    --print("called with args:",key,",",value)
    self.values[key] = value
end

function JsonParser:getValue(key)
    return self.values[key]
end

function JsonParser:toJson(isCompact,indents)
    if type(indents) ~= "number" then indents = 1
    elseif indents < 1 then indents = 1
    end

    local indentationStr = ("    "):rep(indents)

    local output = "{"
    local itr = 0

    for kIndex=1,#self.valueNames do
        itr=itr+1

        local k = self.valueNames[kIndex]
        local v = self.values[k]

        --print("v:",v,",","k:",k)

        if not isCompact then output = output.."\n"..indentationStr end
        output = output.."\""..tostring(k).."\": "

        if type(v) == "function" then

            local result = v(isCompact,indents+1)
            if validateObj(result,JsonParser) then output = output..result:toJson(isCompact,indents+1)
            elseif validateObj(result,JsonArray) then output = output..result:toJson(isCompact,indents+1)
            else output = output..tostring(result)
            end

        elseif type(v) == "table" then
            if type(v.toJson) == "function" then

                local result = v:toJson(isCompact,indents+1)
                if validateObj(result,JsonParser) then output = output..result:toJson(isCompact,indents+1)
                elseif validateObj(result,JsonArray) then output = output..result:toJson(isCompact,indents+1)
                else output = output..tostring(result)
                end

            else output = output..parseTable(v,isCompact,indents+1)
            end

        else output = output..toJsonStyleString(v)
        end

        if itr < self.valuesLen then output = output.."," end
    end
    if not isCompact then
        output = output.."\n"
        if indents > 1 then
            output = output..("    "):rep(indents-1)
        end
    end

    return output.."}"
end