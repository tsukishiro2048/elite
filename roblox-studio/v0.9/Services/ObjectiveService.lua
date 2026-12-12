-- Server-authoritative objective logic for the first Islas Cambiantes contract.
-- Fragments and beacon interactions are validated on the server; the HUD never grants progress.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local Debris = game:GetService("Debris")

local missionWorld = Workspace:WaitForChild("IslasCambiantesPrototype")
local expedition = missionWorld:WaitForChild("Expedicion")
local fragmentsFolder = expedition:WaitForChild("Fragmentos")
local beaconsFolder = expedition:WaitForChild("Balizas")

local TOTAL_OBJECTIVES = 3
local MAX_INTERACTION_DISTANCE = 13
local INACTIVE_BEACON_COLOR = Color3.fromRGB(38, 183, 205)
local ACTIVE_BEACON_COLOR = Color3.fromRGB(255, 208, 115)

local ObjectiveService = {
	Active = false,
	Fragments = {},
	Beacons = {},
	FragmentAvailable = {},
	FragmentDelivered = {},
	BeaconLit = {},
	CarriedByUserId = {},
	LitCount = 0,
	CollectedCount = 0,
	IsParticipant = function()
		return false
	end,
	OnAllBeaconsLit = function()
	end,
	CompletionSent = false,
}

local function getOrderedParts(folder, prefix)
	local parts = table.create(TOTAL_OBJECTIVES)
	for index = 1, TOTAL_OBJECTIVES do
		local part = folder:WaitForChild(prefix .. index)
		assert(part:IsA("BasePart"), prefix .. index .. " must be a BasePart")
		parts[index] = part
	end
	return parts
end

local function getPrompt(part)
	local prompt = part:FindFirstChildOfClass("ProximityPrompt")
	assert(prompt, part:GetFullName() .. " needs a ProximityPrompt")
	return prompt
end

local function getLight(part)
	return part:FindFirstChildOfClass("PointLight")
end

local function isClose(player, part, maxDistance)
	local character = player.Character
	if not character then
		return false
	end

	local rootPart = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not rootPart or not humanoid or humanoid.Health <= 0 then
		return false
	end

	return (rootPart.Position - part.Position).Magnitude <= maxDistance
end

local function createWorldLabel(part, text, color)
	local billboard = part:FindFirstChild("WorldObjectiveLabel")
	local label

	if billboard and billboard:IsA("BillboardGui") then
		label = billboard:FindFirstChild("Caption")
	else
		billboard = Instance.new("BillboardGui")
		billboard.Name = "WorldObjectiveLabel"
		billboard.Adornee = part
		billboard.Size = UDim2.fromOffset(160, 34)
		billboard.StudsOffset = Vector3.new(0, 9, 0)
		billboard.MaxDistance = 20
		billboard.AlwaysOnTop = false
		billboard.LightInfluence = 0
		billboard.Enabled = false
		billboard.Parent = part

		label = Instance.new("TextLabel")
		label.Name = "Caption"
		label.Size = UDim2.fromScale(1, 1)
		label.BackgroundColor3 = Color3.fromRGB(18, 39, 55)
		label.BackgroundTransparency = 0.14
		label.BorderSizePixel = 0
		label.Font = Enum.Font.GothamBold
		label.TextScaled = true
		label.TextWrapped = true
		label.TextStrokeTransparency = 0.75
		label.Parent = billboard

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 9)
		corner.Parent = label
	end

	if label and label:IsA("TextLabel") then
		label.Text = text
		label.TextColor3 = color
	end

	return billboard, label
end

local function flashHighlight(adornee, color)
	if not adornee then
		return
	end

	local highlight = Instance.new("Highlight")
	highlight.Name = "InteractionFlash"
	highlight.Adornee = adornee
	highlight.FillColor = color
	highlight.OutlineColor = color
	highlight.FillTransparency = 0.55
	highlight.OutlineTransparency = 0.05
	highlight.DepthMode = Enum.HighlightDepthMode.Occluded
	highlight.Parent = adornee
	Debris:AddItem(highlight, 0.55)
end

local function setFragmentVisible(fragmentData, visible, promptEnabled)
	fragmentData.Part.Transparency = visible and 0 or 1
	fragmentData.Part.CanQuery = visible
	fragmentData.Prompt.Enabled = promptEnabled
	fragmentData.LabelGui.Enabled = visible and promptEnabled
	if fragmentData.Light then
		fragmentData.Light.Enabled = visible
	end
end

local function setBeaconLit(beaconData, isLit)
	beaconData.Part.Color = isLit and ACTIVE_BEACON_COLOR or INACTIVE_BEACON_COLOR
	beaconData.Part.Material = isLit and Enum.Material.Neon or Enum.Material.Metal
	beaconData.LabelText.Text = string.format("BALIZA %d · %s", beaconData.Index, isLit and "ENCENDIDA" or "APAGADA")
	beaconData.LabelText.TextColor3 = isLit and ACTIVE_BEACON_COLOR or Color3.fromRGB(199, 225, 236)
	beaconData.LabelGui.Enabled = ObjectiveService.Active or isLit
	if beaconData.Light then
		beaconData.Light.Enabled = true
		beaconData.Light.Brightness = isLit and 2.5 or 1.0
		beaconData.Light.Range = isLit and 30 or 22
		beaconData.Light.Color = isLit and ACTIVE_BEACON_COLOR or INACTIVE_BEACON_COLOR
	end
end

local function setPlayerCarrying(player, fragmentIndex)
	if fragmentIndex then
		player:SetAttribute("CarryingLight", true)
		player:SetAttribute("HeldFragmentId", fragmentIndex)
		player:SetAttribute("MissionHint", "Llevas una luz. Cruza al santuario oriental y entrégala en una baliza apagada.")
	else
		player:SetAttribute("CarryingLight", false)
		player:SetAttribute("HeldFragmentId", nil)
		player:SetAttribute("MissionHint", "")
	end
end

function ObjectiveService:RefreshPrompts()
	local hasParticipantWithoutLight = false
	local hasParticipantWithLight = false
	for _, player in ipairs(Players:GetPlayers()) do
		if self.IsParticipant(player) then
			if self.CarriedByUserId[player.UserId] then
				hasParticipantWithLight = true
			else
				hasParticipantWithoutLight = true
			end
		end
	end

	for index, fragmentData in ipairs(self.Fragments) do
		local enabled = self.Active and self.FragmentAvailable[index] == true and hasParticipantWithoutLight
		fragmentData.Prompt.Enabled = enabled
		fragmentData.LabelGui.Enabled = enabled
	end
	for index, beaconData in ipairs(self.Beacons) do
		beaconData.Prompt.Enabled = self.Active and self.BeaconLit[index] ~= true and hasParticipantWithLight
	end
end

function ObjectiveService:Init(isParticipant, onAllBeaconsLit)
	self.IsParticipant = isParticipant
	self.OnAllBeaconsLit = onAllBeaconsLit

	local fragmentParts = getOrderedParts(fragmentsFolder, "Fragmento_")
	local beaconParts = getOrderedParts(beaconsFolder, "Baliza_")

	for index, part in ipairs(fragmentParts) do
		local labelGui, labelText = createWorldLabel(part, string.format("LUZ %d · RECOGER", index), Color3.fromRGB(130, 231, 220))
		local fragmentData = {
			Part = part,
			Prompt = getPrompt(part),
			Light = getLight(part),
			LabelGui = labelGui,
			LabelText = labelText,
		}
		self.Fragments[index] = fragmentData

		fragmentData.Prompt.Triggered:Connect(function(player)
			self:CollectFragment(index, player)
		end)
	end

	for index, part in ipairs(beaconParts) do
		local labelGui, labelText = createWorldLabel(
			part,
			string.format("BALIZA %d · APAGADA", index),
			Color3.fromRGB(199, 225, 236)
		)
		local beaconData = {
			Index = index,
			Part = part,
			Prompt = getPrompt(part),
			Light = getLight(part),
			LabelGui = labelGui,
			LabelText = labelText,
		}
		self.Beacons[index] = beaconData

		beaconData.Prompt.Triggered:Connect(function(player)
			self:ActivateBeacon(index, player)
		end)
	end

	self:Reset()
end

function ObjectiveService:StartRun()
	self.Active = true
	self.LitCount = 0
	self.CollectedCount = 0
	self.CompletionSent = false
	table.clear(self.CarriedByUserId)
	table.clear(self.FragmentDelivered)
	table.clear(self.BeaconLit)

	for index, fragmentData in ipairs(self.Fragments) do
		self.FragmentAvailable[index] = true
		self.FragmentDelivered[index] = false
		setFragmentVisible(fragmentData, true, true)
	end

	for index, beaconData in ipairs(self.Beacons) do
		self.BeaconLit[index] = false
		setBeaconLit(beaconData, false)
	end

	for _, player in ipairs(Players:GetPlayers()) do
		if self.IsParticipant(player) then
			setPlayerCarrying(player, nil)
		end
	end

	self:PublishProgress()
	self:RefreshPrompts()
end

function ObjectiveService:Stop()
	self.Active = false
	for _, fragmentData in ipairs(self.Fragments) do
		fragmentData.Prompt.Enabled = false
	end
	for _, beaconData in ipairs(self.Beacons) do
		beaconData.Prompt.Enabled = false
	end
end

function ObjectiveService:Reset()
	self:Stop()
	self.LitCount = 0
	self.CollectedCount = 0
	self.CompletionSent = false
	table.clear(self.CarriedByUserId)
	table.clear(self.FragmentDelivered)
	table.clear(self.BeaconLit)

	for index, fragmentData in ipairs(self.Fragments) do
		self.FragmentAvailable[index] = false
		self.FragmentDelivered[index] = false
		setFragmentVisible(fragmentData, true, false)
	end

	for index, beaconData in ipairs(self.Beacons) do
		self.BeaconLit[index] = false
		setBeaconLit(beaconData, false)
	end

	for _, player in ipairs(Players:GetPlayers()) do
		setPlayerCarrying(player, nil)
	end

	self:PublishProgress()
end

function ObjectiveService:PublishProgress()
	Workspace:SetAttribute("BeaconsLit", self.LitCount)
	Workspace:SetAttribute("BeaconsTotal", #self.Beacons)
	Workspace:SetAttribute("LightsCollected", self.CollectedCount)
	Workspace:SetAttribute("LightsTotal", #self.Fragments)
	Workspace:SetAttribute("MissionCanExtract", self.LitCount >= #self.Beacons)
end

function ObjectiveService:CollectFragment(index, player)
	if not self.Active or not self.IsParticipant(player) then
		return
	end
	if not self.FragmentAvailable[index] then
		return
	end
	if not isClose(player, self.Fragments[index].Part, MAX_INTERACTION_DISTANCE) then
		return
	end

	if self.CarriedByUserId[player.UserId] then
		player:SetAttribute("MissionHint", "Ya llevas una luz. Llévala a una baliza apagada primero.")
		player:SetAttribute("MissionToast", "Entrega la luz que llevas antes de recoger otra.")
		return
	end

	self.FragmentAvailable[index] = false
	self.CarriedByUserId[player.UserId] = index
	self.CollectedCount += 1
	setFragmentVisible(self.Fragments[index], false, false)
	setPlayerCarrying(player, index)
	player:SetAttribute("MissionToast", "Luz recogida. Cruza al santuario oriental para entregarla.")
	flashHighlight(player.Character, Color3.fromRGB(130, 231, 220))
	self:PublishProgress()
	self:RefreshPrompts()
end

function ObjectiveService:ActivateBeacon(index, player)
	if not self.Active or not self.IsParticipant(player) then
		return
	end
	if self.BeaconLit[index] then
		return
	end
	if not isClose(player, self.Beacons[index].Part, MAX_INTERACTION_DISTANCE) then
		return
	end

	local fragmentIndex = self.CarriedByUserId[player.UserId]
	if not fragmentIndex then
		player:SetAttribute("MissionHint", "No llevas luz. Regresa al centro y cruza el puente oeste hasta la isla de luces; recoge una esfera y vuelve al santuario.")
		player:SetAttribute("MissionToast", "Sin luz: vuelve al centro y sigue los letreros hacia la isla oeste.")
		return
	end
	if self.FragmentDelivered[fragmentIndex] then
		player:SetAttribute("MissionHint", "Esa luz ya se entregó. Busca otro fragmento.")
		return
	end

	self.CarriedByUserId[player.UserId] = nil
	self.FragmentDelivered[fragmentIndex] = true
	self.BeaconLit[index] = true
	self.LitCount += 1
	setPlayerCarrying(player, nil)
	setBeaconLit(self.Beacons[index], true)
	player:SetAttribute("MissionToast", string.format("Baliza activada: %d/%d.", self.LitCount, #self.Beacons))
	flashHighlight(self.Beacons[index].Part, ACTIVE_BEACON_COLOR)
	self:PublishProgress()
	self:RefreshPrompts()

	if self.LitCount >= #self.Beacons and not self.CompletionSent then
		self.CompletionSent = true
		self.OnAllBeaconsLit()
	end
end

function ObjectiveService:ReleaseCarriedFragment(player)
	local fragmentIndex = self.CarriedByUserId[player.UserId]
	if not fragmentIndex then
		return
	end

	self.CarriedByUserId[player.UserId] = nil
	if self.Active and not self.FragmentDelivered[fragmentIndex] then
		self.FragmentAvailable[fragmentIndex] = true
		self.CollectedCount = math.max(0, self.CollectedCount - 1)
		setFragmentVisible(self.Fragments[fragmentIndex], true, true)
		self:PublishProgress()
	end
	self:RefreshPrompts()
end

return ObjectiveService
