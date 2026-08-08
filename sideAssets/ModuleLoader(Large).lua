ModuleLoader = {}

local function recursiveProceedingSearch(preDir, target, debug)
    local files = fs.list(preDir)

    local dirsSearched = 0
    local file, filePath, dirsSearchedInternal, finalPath
    for i=1,#files do
        file = files[i]
        filePath = preDir.."/"..file

        if file == target then --target file is right here in this directory
            return dirsSearched, filePath
        elseif fs.isDir(filePath) then
            if debug then print("searching '"..filePath.."'") end
            dirsSearched = dirsSearched + 1

            dirsSearchedInternal, finalPath = recursiveProceedingSearch(filePath, target, debug)

            if finalPath then return dirsSearched, finalPath end

            dirsSearched = dirsSearched + dirsSearchedInternal
        end
    end
    return dirsSearched, nil
end

ModuleLoader.findFileProceeding = function (startDir, targetFile, debug)
    targetFile = tostring(targetFile)
    startDir = tostring(startDir or "")

    local files = fs.list(startDir)

    if #files == 0 then error("no files found in directory '"..startDir.."'") end

    local dirsSearched = 0
    local file, filePath, dirsSearchedInternal, finalPath
    for i=1,#files do
        file = files[i]
        if #startDir == 0 then
            filePath = startDir..file
        else
            filePath = startDir.."/"..file
        end

        if file == targetFile then --target file is right here in this directory
            if debug then print("target file found at '"..filePath.."' after searching "..dirsSearched.." directories") end
            return filePath
        elseif fs.isDir(filePath) then
            if debug then print("searching '"..filePath.."'") end
            dirsSearched = dirsSearched + 1

            dirsSearchedInternal, finalPath = recursiveProceedingSearch(filePath, targetFile, debug)

            dirsSearched = dirsSearched + dirsSearchedInternal

            if finalPath then 
                if debug then print("target file found at '"..finalPath.."' after searching "..dirsSearched.." directories") end
                return finalPath
            end
        end
    end
    error("could not find file '"..targetFile.."' searched ("..dirsSearched.." folders)")
end

function ModuleLoader.findPackageProceeding(startDir,targetFile,debug)
    local filePath = ModuleLoader.findFileProceeding(startDir,targetFile..".lua",debug)
    return filePath:sub(1,#filePath-4)
end