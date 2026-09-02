local function hasValidConfig(manifest)
    if type(manifest.config) ~= "table" then return false
    elseif type(manifest.config.type) ~= "string" then return false
    elseif manifest.config.type ~= "include" and manifest.config.type ~= "exclude" then return false
    elseif type(manifest.config.conditions) ~= "table" then return false
    elseif #manifest.config.conditions == 0 then return false
    end
    return true
end

local function specialEquals(i1,i2)
    if not i1 and i2 == nil then return true end
    return i1 == i2
end

local function getConditionData(condition,dataIn)
    local output
    for k,v in pairs(condition) do
        if k == "indices" then
            if type(v) ~= "table" then return nil end
            output = v
        else
            if not specialEquals(v,dataIn[k]) then return nil end
        end
    end
    return output
end

PackageManager = {
    loadPackages = function (mountDir,dataIn)
        if not fs.exists(mountDir.."/packages.json") then error("did not find packages.json in '"..mountDir.."'") end

        local manifestHandle = io.open(mountDir.."/packages.json","r")
        if not manifestHandle then error("could not open file handle for '"..manifestHandle.."/packages.json'") end

        local manifest,sError = textutils.unserialiseJSON(manifestHandle:read("a"))
        manifestHandle:close()

        if sError then error("unable to read manifest: "..sError)
        elseif not (type(manifest.packages) == "table") then error("no \"packages\" list in manifest")
        end

        local importList = manifest.packages
        local importListLen = #manifest.packages
        if type(dataIn) == "table" and hasValidConfig(manifest) then
            local conditions = manifest.config.conditions
            if manifest.config.type == "include" then
                importList = {}

                local conditionData
                for i=1,#conditions do
                    conditionData = getConditionData(conditions[i],dataIn)

                    if conditionData then
                        for j=1,#conditionData do
                            table.insert(importList,manifest.packages[conditionData[j]])
                        end
                    end
                end

                importListLen = #importList

            else --must be exclude cause there are only two config types
                local conditionData
                for i=1,#conditions do
                    conditionData = getConditionData(conditions[i],dataIn)

                    if conditionData then
                        for j=1,#conditionData do
                            importList[conditionData[j]] = nil
                        end
                    end
                end
            end
        end

        local packagePath
        for i=1,importListLen do
            packagePath = importList[i]

            if type(packagePath) == "string" then
                local totalPath = mountDir.."/"..packagePath
                if fs.isDir(totalPath) and PackageManager.hasManifest(totalPath) then
                    print("scanning: "..totalPath)
                    xpcall(function ()
                        PackageManager.loadPackages(totalPath,dataIn)
                    end,function (msg)
                        local color = term.getTextColor()
                        term.setTextColor(colors.red)
                        print(msg)
                        term.setTextColor(color)
                    end)
                elseif fs.exists(totalPath..".lua") then
                    local requirePath = totalPath:gsub(shell.dir().."/","")
                    print("require-ing "..requirePath)
                    require(requirePath)
                end
            end
        end
    end,

    hasManifest = function (mountDir)
        return fs.exists(mountDir.."/packages.json")
    end
}