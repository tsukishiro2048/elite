-- Mission lifecycle for the first Islas Cambiantes vertical slice.
-- The server owns party membership, state transitions, extraction, and rewards.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local ObjectiveService = require(script.Parent:WaitForChild("ObjectiveService"))

local missionWorld = Workspace:WaitForChild("IslasCambiantesPrototype")
local port = missionWorld:WaitForChild("Puerto")
local expedition = missionWorld:WaitForChild("Expedicion")
local portSpawn = port:WaitForChild("SpawnPuerto")
local missionSpawn = expedition:WaitForChild("PuntoDeAparicion")
local contractBoard = port:WaitForChild("TablonContratos")
local startPrompt = contractBoard:WaitForChild("ProximityPrompt")
local returnPortal = expedition:WaitForChild("PortalRetorno")
local returnPrompt = returnPortal:WaitForChild("ProximityPrompt")
local extractionGate = expedition:WaitForChild("Salida")
local extractionPrompt = extractionGate:WaitForChild("ProximityPrompt")
local exitReturnPortal = expedition:WaitForChild("PortalRetornoSalida")
local exitReturnPrompt = exitReturnPortal:WaitForChild("ProximityPrompt")
local fragmentIsland = expedition:WaitForChild("IslaFragmentos")
local beaconIsland = expedition:WaitForChild("SantuarioBalizas")
local signLightsCenter = expedition:WaitForChild("SenalLucesCentro")
local signSanctuaryCenter = expedition:WaitForChild("SenalSantuarioCentro")
local signCenterFromLights = expedition:WaitForChild("SenalCentroLuces")
local signCenterFromSanctuary = expedition:WaitForChild("SenalCentroSantuario")

local MAX_PARTY_SIZE = 4
local REWARD_SEEDS = 5
local INTERACTION_DISTANCE = 14
local CHARACTER_OFFSET = Vector3.new(0, 4, 0)

local function createWorldLabel(part, text, color, maxDistance, offset, size)
	local billboard = part:FindFirstChild("WorldObjectiveLabel")
	local label
	if billboard and billboard:IsA("BillboardGui") then
		label = billboard:FindFirstChild("Caption")
	else
		billboard = Instance.new("BillboardGui")
		billboard.Name = "WorldObjectiveLabel"
		billboard.Adornee = part
		billboard.Size = size or UDim2.fromOffset(176, 42)
		billboard.StudsOffset = offset or Vector3.new(0, 7, 0)
		billboard.MaxDistance = maxDistance or 65
		billboard.AlwaysOnTop = true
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

local extractionLabelGui, extractionLabelText = createWorldLabel(
	extractionGate,
	"SALIDA · BLOQUEADA",
	Color3.fromRGB(255, 215, 137),
	52
)
local returnLabelGui, returnLabelText = createWorldLabel(
	returnPortal,
	"VOLVER SOLO",
	Color3.fromRGB(130, 231, 220),
	38
)
local exitReturnLabelGui, exitReturnLabelText = createWorldLabel(
	exitReturnPortal,
	"VOLVER AL PUERTO",
	Color3.fromRGB(130, 231, 220),
	52
)
local fragmentIslandLabelGui = createWorldLabel(
	fragmentIsland,
	"ISLA DE LUCES · OESTE",
	Color3.fromRGB(130, 231, 220),
	62,
	Vector3.new(0, 18, 0),
	UDim2.fromOffset(220, 48)
)
local beaconIslandLabelGui = createWorldLabel(
	beaconIsland,
	"SANTUARIO DE BALIZAS · ESTE",
	Color3.fromRGB(255, 215, 137),
	62,
	Vector3.new(0, 18, 0),
	UDim2.fromOffset(220, 48)
)

local wayfindingLabelGuis = {}
for _, sign in ipairs({
	{Part = signLightsCenter, Text = "← LUCES · OESTE", Color = Color3.fromRGB(130, 231, 220)},
	{Part = signSanctuaryCenter, Text = "SANTUARIO · BALIZAS →", Color = Color3.fromRGB(255, 215, 137)},
	{Part = signCenterFromLights, Text = "→ CENTRO", Color = Color3.fromRGB(130, 231, 220)},
	{Part = signCenterFromSanctuary, Text = "← CENTRO · LUEGO OESTE", Color = Color3.fromRGB(255, 215, 137)},
}) do
	local billboard = createWorldLabel(
		sign.Part,
		sign.Text,
		sign.Color,
		90,
		Vector3.new(0, 3.5, 0),
		UDim2.fromOffset(220, 50)
	)
	table.insert(wayfindingLabelGuis, billboard)
end

local MissionService = {
	State = "Port",
	RunId = 0,
	Participants = {},
	Initialized = false,
}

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

local function teleportCharacter(character, marker, offset)
	if not character or not character.Parent then
		return
	end
	local rootPart = character:FindFirstChild("HumanoidRootPart")
	if not rootPart then
		return
	end
	character:PivotTo(marker.CFrame + (offset or CHARACTER_OFFSET))
end

local function teleportPlayer(player, marker, offset)
	local character = player.Character
	if character and character:FindFirstChild("HumanoidRootPart") then
		teleportCharacter(character, marker, offset)
		return
	end

	task.spawn(function()
		local nextCharacter = player.Character or player.CharacterAdded:Wait()
		local rootPart = nextCharacter:WaitForChild("HumanoidRootPart", 10)
		if not rootPart or player.Parent ~= Players then
			return
		end

		if marker == missionSpawn and MissionService:IsInParty(player) and MissionService.State ~= "Port" then
			teleportCharacter(nextCharacter, marker, offset)
		elseif marker == portSpawn and MissionService.State == "Port" and not MissionService:IsInParty(player) then
			teleportCharacter(nextCharacter, marker, offset)
		end
	end)
end

local function partyOffset(index)
	local sideOffset = index % 2 == 1 and -2 or 2
	local rowOffset = math.floor((index - 1) / 2) * 3
	return CHARACTER_OFFSET + Vector3.new(sideOffset, 0, rowOffset)
end

local function countParticipants(self)
	local count = 0
	for userId, player in pairs(self.Participants) do
		if player.Parent == Players then
			count += 1
		else
			self.Participants[userId] = nil
		end
	end
	return count
end

function MissionService:IsInParty(player)
	return player ~= nil and self.Participants[player.UserId] == player
end

function MissionService:RefreshPrompts()
	startPrompt.Enabled = self.State == "Port"
	local showRouteSigns = self.State == "Expedition" or self.State == "Summary"
	for _, billboard in ipairs(wayfindingLabelGuis) do
		billboard.Enabled = showRouteSigns
	end

	if self.State == "Expedition" then
		fragmentIslandLabelGui.Enabled = true
		beaconIslandLabelGui.Enabled = true
		returnPrompt.Enabled = true
		returnPrompt.ActionText = "Volver"
		returnPrompt.ObjectText = "Solo tú al puerto"
		returnLabelText.Text = "VOLVER SOLO AL PUERTO"
		returnLabelGui.Enabled = true

		local canExtract = Workspace:GetAttribute("MissionCanExtract") == true
		extractionPrompt.Enabled = canExtract
		extractionPrompt.ActionText = "Extraer"
		extractionPrompt.ObjectText = "Salida de la expedición"
		extractionLabelText.Text = canExtract and "SALIDA · EXTRAER" or "SALIDA · BLOQUEADA"
		extractionLabelGui.Enabled = true

		exitReturnPrompt.Enabled = false
		exitReturnPrompt.ActionText = "Volver"
		exitReturnPrompt.ObjectText = "Puerto de Bruma"
		exitReturnLabelGui.Enabled = false
	elseif self.State == "Summary" then
		fragmentIslandLabelGui.Enabled = true
		beaconIslandLabelGui.Enabled = true
		returnPrompt.Enabled = true
		returnPrompt.ActionText = "Volver"
		returnPrompt.ObjectText = "Puerto de Bruma"
		returnLabelText.Text = "VOLVER AL PUERTO"
		returnLabelGui.Enabled = true

		extractionPrompt.Enabled = false
		extractionPrompt.ActionText = "Extraer"
		extractionPrompt.ObjectText = "Salida de la expedición"
		extractionLabelGui.Enabled = false

		exitReturnPrompt.Enabled = true
		exitReturnPrompt.ActionText = "Volver al puerto"
		exitReturnPrompt.ObjectText = "Puerto de Bruma"
		exitReturnLabelText.Text = "VOLVER AL PUERTO"
		exitReturnLabelGui.Enabled = true
	else
		fragmentIslandLabelGui.Enabled = false
		beaconIslandLabelGui.Enabled = false
		returnPrompt.Enabled = false
		extractionPrompt.Enabled = false
		exitReturnPrompt.Enabled = false
		returnPrompt.ActionText = "Volver"
		returnPrompt.ObjectText = "Puerto de Bruma"
		extractionPrompt.ActionText = "Extraer"
		extractionPrompt.ObjectText = "Salida de la expedición"
		exitReturnPrompt.ActionText = "Volver"
		exitReturnPrompt.ObjectText = "Puerto de Bruma"
		returnLabelGui.Enabled = false
		extractionLabelGui.Enabled = false
		exitReturnLabelGui.Enabled = false
	end
end

function MissionService:MarkReadyToExtract()
	if self.State ~= "Expedition" then
		return
	end

	Workspace:SetAttribute("MissionCanExtract", true)
	Workspace:SetAttribute("MissionNotice", "Las tres balizas están encendidas. Acércate a la salida para terminar.")
	for _, participant in pairs(self.Participants) do
		if participant.Parent == Players then
			participant:SetAttribute("MissionToast", "¡Salida desbloqueada! Sigue el camino hasta la puerta dorada.")
		end
	end
	self:RefreshPrompts()
end

function MissionService:StartExpedition(player)
	if self.State ~= "Port" or not isClose(player, contractBoard, INTERACTION_DISTANCE) then
		return
	end

	local currentPlayers = Players:GetPlayers()
	if #currentPlayers > MAX_PARTY_SIZE then
		Workspace:SetAttribute("MissionNotice", "Esta expedición admite de una a cuatro personas. Vuelve a intentarlo con un grupo más pequeño.")
		return
	end

	self.RunId += 1
	self.Participants = {}
	for _, participant in ipairs(currentPlayers) do
		self.Participants[participant.UserId] = participant
		participant:SetAttribute("MissionParticipant", true)
		participant:SetAttribute("MissionCompleted", false)
		participant:SetAttribute("LastMissionReward", 0)
		participant:SetAttribute("MissionHint", "")
		participant:SetAttribute("MissionToast", "Ve al oeste por el puente para recoger las luces.")
		participant:SetAttribute("CarryingLight", false)
		participant:SetAttribute("HeldFragmentId", nil)
	end

	self.State = "Expedition"
	Workspace:SetAttribute("MissionRunId", self.RunId)
	Workspace:SetAttribute("MissionState", self.State)
	Workspace:SetAttribute("MissionNotice", "Recoge luces en la isla occidental y entrégalas en el santuario oriental.")
	ObjectiveService:StartRun()
	self:RefreshPrompts()

	for index, participant in ipairs(currentPlayers) do
		teleportPlayer(participant, missionSpawn, partyOffset(index))
	end
end

function MissionService:CompleteExpedition(player)
	if self.State ~= "Expedition" or not self:IsInParty(player) then
		return
	end
	if Workspace:GetAttribute("MissionCanExtract") ~= true then
		player:SetAttribute("MissionHint", "Primero enciende las tres balizas para desbloquear la salida.")
		return
	end
	if not isClose(player, extractionGate, INTERACTION_DISTANCE) then
		return
	end

	self.State = "Summary"
	ObjectiveService:Stop()
	Workspace:SetAttribute("MissionState", self.State)
	Workspace:SetAttribute("MissionNotice", "Expedición completada. Cada participante recibió 5 semillas de sesión.")

	for _, participant in pairs(self.Participants) do
		if participant.Parent == Players then
			local currentSeeds = participant:GetAttribute("SessionSeeds") or 0
			participant:SetAttribute("SessionSeeds", currentSeeds + REWARD_SEEDS)
			participant:SetAttribute("MissionCompleted", true)
			participant:SetAttribute("LastMissionReward", REWARD_SEEDS)
			participant:SetAttribute("MissionHint", "¡Buen trabajo! Usa el portal junto a la salida o el portal de inicio para volver al puerto.")
			participant:SetAttribute("MissionToast", "+5 semillas de sesión. Expedición completada.")
		end
	end

	self:RefreshPrompts()
end

function MissionService:CloseRunIfEmpty()
	if self.State == "Port" or countParticipants(self) > 0 then
		return
	end

	self.State = "Port"
	self.Participants = {}
	ObjectiveService:Reset()
	Workspace:SetAttribute("MissionState", self.State)
	Workspace:SetAttribute("MissionCanExtract", false)
	Workspace:SetAttribute("MissionNotice", "La expedición terminó. El puerto está listo cuando quieras iniciar otra.")
	self:RefreshPrompts()
end

function MissionService:ReturnToPort(player, promptPart)
	if self.State == "Port" or not player or not self:IsInParty(player) then
		return
	end
	if promptPart and not isClose(player, promptPart, INTERACTION_DISTANCE) then
		return
	end

	local previousState = self.State
	ObjectiveService:ReleaseCarriedFragment(player)
	self.Participants[player.UserId] = nil
	player:SetAttribute("MissionParticipant", false)
	player:SetAttribute("CarryingLight", false)
	player:SetAttribute("HeldFragmentId", nil)

	if previousState == "Expedition" then
		player:SetAttribute("MissionCompleted", false)
		player:SetAttribute("LastMissionReward", 0)
		player:SetAttribute("MissionHint", "Has vuelto al puerto. El grupo puede continuar; tus semillas anteriores se conservan.")
		player:SetAttribute("MissionToast", "Regresaste al puerto. La expedición continúa para el grupo.")
	else
		player:SetAttribute("MissionHint", "Has vuelto al puerto. Espera aquí si el resto del grupo sigue en la expedición.")
		player:SetAttribute("MissionToast", "Volviste al puerto. Tus semillas de sesión están a salvo.")
	end

	teleportPlayer(player, portSpawn)
	if countParticipants(self) == 0 then
		self:CloseRunIfEmpty()
	else
		self:RefreshPrompts()
	end
end

function MissionService:SetupPlayer(player)
	player:SetAttribute("SessionSeeds", player:GetAttribute("SessionSeeds") or 0)
	player:SetAttribute("MissionParticipant", false)
	player:SetAttribute("MissionCompleted", false)
	player:SetAttribute("LastMissionReward", 0)
	player:SetAttribute("CarryingLight", false)
	player:SetAttribute("HeldFragmentId", nil)
	player:SetAttribute("MissionHint", "")
	player:SetAttribute("MissionToast", "")

	player.CharacterAdded:Connect(function(character)
		task.delay(0.2, function()
			if player.Parent ~= Players then
				return
			end
			if self:IsInParty(player) and self.State ~= "Port" then
				teleportCharacter(character, missionSpawn)
			elseif self.State == "Port" and not self:IsInParty(player) then
				teleportCharacter(character, portSpawn)
			end
		end)
	end)

	if player.Character then
		task.defer(function()
			if self:IsInParty(player) and self.State ~= "Port" then
				teleportCharacter(player.Character, missionSpawn)
			end
		end)
	end
end

function MissionService:OnPlayerRemoving(player)
	if not self:IsInParty(player) then
		return
	end

	ObjectiveService:ReleaseCarriedFragment(player)
	self.Participants[player.UserId] = nil

	if self.State ~= "Port" and countParticipants(self) == 0 then
		self:CloseRunIfEmpty()
	end
end

function MissionService:Init()
	if self.Initialized then
		return
	end
	self.Initialized = true
	self.State = "Port"
	self.RunId = 0
	self.Participants = {}

	ObjectiveService:Init(
		function(player)
			return player.Parent == Players and self.State == "Expedition" and self:IsInParty(player)
		end,
		function()
			self:MarkReadyToExtract()
		end
	)
	ObjectiveService:Reset()

	Workspace:SetAttribute("MissionState", "Port")
	Workspace:SetAttribute("MissionRunId", 0)
	Workspace:SetAttribute("MissionNotice", "Acércate al tablón del puerto para iniciar la expedición.")
	Workspace:SetAttribute("MissionCanExtract", false)
	Workspace:SetAttribute("BeaconsLit", 0)
	Workspace:SetAttribute("BeaconsTotal", 3)
	Workspace:SetAttribute("LightsCollected", 0)
	Workspace:SetAttribute("LightsTotal", 3)

	startPrompt.Triggered:Connect(function(player)
		self:StartExpedition(player)
	end)

	returnPrompt.Triggered:Connect(function(player)
		self:ReturnToPort(player, returnPortal)
	end)

	extractionPrompt.Triggered:Connect(function(player)
		if self.State == "Expedition" then
			self:CompleteExpedition(player)
		end
	end)

	exitReturnPrompt.Triggered:Connect(function(player)
		self:ReturnToPort(player, exitReturnPortal)
	end)

	Players.PlayerAdded:Connect(function(player)
		self:SetupPlayer(player)
	end)
	Players.PlayerRemoving:Connect(function(player)
		self:OnPlayerRemoving(player)
	end)
	for _, player in ipairs(Players:GetPlayers()) do
		self:SetupPlayer(player)
	end

	self:RefreshPrompts()

	task.spawn(function()
		while missionWorld.Parent do
			for _, player in ipairs(Players:GetPlayers()) do
				local character = player.Character
				local rootPart = character and character:FindFirstChild("HumanoidRootPart")
				if rootPart and rootPart.Position.Y < -25 then
					if self:IsInParty(player) and self.State ~= "Port" then
						teleportPlayer(player, missionSpawn)
					else
						teleportPlayer(player, portSpawn)
					end
				end
			end
			task.wait(1)
		end
	end)
end

return MissionService
