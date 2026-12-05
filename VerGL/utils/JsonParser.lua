--#include JsonArray.lua

JsonParser = {}
JsonParser.__index = JsonParser

local function parseTable(table,isCompact,indents)
    local output = "["

    local indentationStr = (_TAB_STR):rep(indents)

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
            output = output..(_TAB_STR):rep(indents-1)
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

---creates a new JsonParser
---@return JsonParser parser an empty Json parser
function JsonParser:new()
    local obj = {}

    obj.values = {} --name defines key and value defines well, value
    obj.valuesLen = 0
    obj.valueNames = {} --keeps track of all existing names

    setmetatable(obj, self)
    return obj
end

---puts a value into the JsonParser
---@param key string the name under which you want to put the given value
---@param value any the value you want to have under the given key
---@warn can override values if given the same key
---@see JsonArray JsonArray a class to make arrays/tables more coordinated for the JsonParser
function JsonParser:putValue(key,value)
    if not tableContains(self.valueNames,key) then
        self.valuesLen = self.valuesLen + 1
        self.valueNames[self.valuesLen] = key
    end
    --print("called with args:",key,",",value)
    self.values[key] = value
end

---puts a value into the JsonParser if it doesn't exist yet
---@param key string the name under which you want to put the given value
---@param value any the value you want to have under the given key
---@see JsonArray JsonArray a class to make arrays/tables more coordinated for the JsonParser
function JsonParser:putNewValue(key,value)
    if tableContains(self.valueNames,key) then return end
    self.valuesLen = self.valuesLen + 1
    self.valueNames[self.valuesLen] = key
    self.values[key] = value
end

---retrieves the value under a given key from this JsonParser
---@param key string the key whose value to look for
---@return any value the value under that key
function JsonParser:getValue(key)
    return self.values[key]
end

---turns this JsonParser's content into a string
---@param isCompact boolean if `true` will compact the result into one line
---@param indents number the amount of tabs used for formatting (only used if not set to compact)
---@return string jsonStr the formatted json version of this JsonParser's content
function JsonParser:toJson(isCompact,indents)
    if type(indents) ~= "number" then indents = 1
    elseif indents < 1 then indents = 1
    end

    local indentationStr = (_TAB_STR):rep(indents)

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
            output = output..(_TAB_STR):rep(indents-1)
        end
    end

    return output.."}"
end