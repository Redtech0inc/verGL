JsonArray = {}
JsonArray.__index = JsonArray

local function validateObj(obj,metatable)
    if not obj then return false
    elseif type(obj) ~= "table" then return false
    elseif getmetatable(obj) ~= metatable then return false
    end
    return true
end

local function toJsonStyleString(value)
    if type(value) == "nil" then return "null"
    elseif type(value)=="string" or type(value)=="thread" or type(value)=="userdata" then return "\""..tostring(value).."\"" end --treat all data types that we can't really process down below as a string by default
    return tostring(value)
end

local function parseTable(table,len,isCompact,indents)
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

            else output = output..parseTable(value, #value, isCompact, indents+1)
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
    table.insert(self.table,value)
    self.len = self.len+1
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

    return parseTable(self.table,self.len,isCompact,indents)
end