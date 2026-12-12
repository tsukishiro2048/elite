-- Islas Cambiantes — misión de prueba
-- Este Script corre en el servidor. El escenario visible está guardado en el Place.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local REWARD_SEEDS = 5
local TOTAL_MOTES = 3

local mission = Workspace:WaitForChild("IslasCambiantesPrototype")
local spawn = mission:WaitForChild("PuntoDeAparicion")
local beacon = mission:WaitForChild("Faro")
local beaconPrompt = beacon:WaitForChild("ProximityPrompt")
local moteFolder = mission:WaitForChild("Luces")
local motes = {}

for index = 1, TOTAL_MOTES do
	local mote = moteFolder:WaitForChild("Luz_" .. index)
	local prompt = mote:WaitForChild("ProximityPrompt")
	local light = mote:FindFirstChildOfClass("PointLight")
	table.insert(motes, {
		part = mote,
		prompt = prompt,
		light = light,
	})
end

local beaconLight = beacon:FindFirstChildOfClass("PointLight")

Workspace:SetAttribute("PrototypeMotesCollected", 0)
Workspace:SetAttribute("PrototypeMotesTotal", TOTAL_MOTES)
Workspace:SetAttribute("PrototypeMissionComplete", false)
beaconPrompt.Enabled = false

local collectedByIndex = {}
local collectedCount = 0
local claimedByUserId = {}
local initializedUserIds = {}

local function getRootPart(player)
	local character = player.Character
	if not character then
		return nil
	end
	return character:FindFirstChild("HumanoidRootPart")
end

local function isClose(player, part, maxDistance)
	local rootPart = getRootPart(player)
	if not rootPart then
		return false
	end

	local humanoid = rootPart.Parent and rootPart.Parent:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then
		return false
	end

	return (rootPart.Position - part.Position).Magnitude <= maxDistance
end

local function setupPlayer(player)
	if initializedUserIds[player.UserId] then
		return
	end
	initializedUserIds[player.UserId] = true

	local alreadyClaimed = claimedByUserId[player.UserId] == true
	player:SetAttribute("PrototypeSeeds", alreadyClaimed and REWARD_SEEDS or 0)
	player:SetAttribute("PrototypeCompleted", alreadyClaimed)
end

Players.PlayerAdded:Connect(setupPlayer)
Players.PlayerRemoving:Connect(function(player)
	initializedUserIds[player.UserId] = nil
end)
for _, player in ipairs(Players:GetPlayers()) do
	setupPlayer(player)
end

local function finishMission()
	if Workspace:GetAttribute("PrototypeMissionComplete") then
		return
	end

	Workspace:SetAttribute("PrototypeMissionComplete", true)
	beacon.Color = Color3.fromRGB(255, 211, 115)
	beacon.Material = Enum.Material.Neon
	if beaconLight then
		beaconLight.Brightness = 2.5
	end
	beaconPrompt.Enabled = true
end

for index, moteData in ipairs(motes) do
	moteData.prompt.Triggered:Connect(function(player)
		if collectedByIndex[index] or Workspace:GetAttribute("PrototypeMissionComplete") then
			return
		end
		if not isClose(player, moteData.part, moteData.prompt.MaxActivationDistance + 3) then
			return
		end

		collectedByIndex[index] = true
		collectedCount += 1
		Workspace:SetAttribute("PrototypeMotesCollected", collectedCount)
		moteData.prompt.Enabled = false
		moteData.part.Transparency = 1
		if moteData.light then
			moteData.light.Enabled = false
		end

		if collectedCount >= TOTAL_MOTES then
			finishMission()
		end
	end)
end

beaconPrompt.Triggered:Connect(function(player)
	if not Workspace:GetAttribute("PrototypeMissionComplete") then
		return
	end
	if claimedByUserId[player.UserId] then
		return
	end
	if not isClose(player, beacon, beaconPrompt.MaxActivationDistance + 3) then
		return
	end

	claimedByUserId[player.UserId] = true
	player:SetAttribute("PrototypeCompleted", true)
	player:SetAttribute("PrototypeSeeds", REWARD_SEEDS)
end)

-- Si alguien cae fuera de la isla, el servidor lo devuelve al punto de inicio.
task.spawn(function()
	while mission.Parent do
		for _, player in ipairs(Players:GetPlayers()) do
			local rootPart = getRootPart(player)
			if rootPart and rootPart.Position.Y < -25 and player.Character then
				player.Character:PivotTo(spawn.CFrame + Vector3.new(0, 4, 0))
			end
		end
		task.wait(1)
	end
end)
