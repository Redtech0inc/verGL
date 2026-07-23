local mountPath = shell.getRunningProgram()
local pathDiv = string.find(mountPath,"/",nil,true)

if pathDiv == nil then mountPath = ""
else mountPath = string.sub(mountPath,1,pathDiv) end
if mountPath == "rom/" then mountPath = "" end

require(mountPath.."VerGL/VerGLWindow")
require(mountPath.."VerGL/Vector2")