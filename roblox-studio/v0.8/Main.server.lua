-- Entry point for the vertical-slice server services.

local servicesFolder = script.Parent:WaitForChild("Services")
local MissionService = require(servicesFolder:WaitForChild("MissionService"))

MissionService:Init()
