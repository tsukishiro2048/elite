-- Islas Cambiantes — HUD del primer prototipo
-- En el Place: StarterPlayer/StarterPlayerScripts/HUD.client.lua.
-- Solo muestra información; la recompensa la controla el servidor.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local oldGui = playerGui:FindFirstChild("IslasPrototypeHUD")
if oldGui then
	oldGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "IslasPrototypeHUD"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Name = "StatusPanel"
panel.AnchorPoint = Vector2.new(0.5, 0)
panel.Position = UDim2.new(0.5, 0, 0, 12)
panel.Size = UDim2.new(0.9, 0, 0, 92)
panel.BackgroundColor3 = Color3.fromRGB(18, 39, 55)
panel.BackgroundTransparency = 0.12
panel.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = panel

local status = Instance.new("TextLabel")
status.Name = "Status"
status.Position = UDim2.new(0, 10, 0, 5)
status.Size = UDim2.new(1, -20, 0, 45)
status.BackgroundTransparency = 1
status.Font = Enum.Font.GothamBold
status.TextColor3 = Color3.fromRGB(255, 255, 255)
status.TextScaled = true
status.TextWrapped = true
status.Parent = panel

local hint = Instance.new("TextLabel")
hint.Name = "Hint"
hint.Position = UDim2.new(0, 10, 0, 51)
hint.Size = UDim2.new(1, -20, 0, 32)
hint.BackgroundTransparency = 1
hint.Font = Enum.Font.Gotham
hint.TextColor3 = Color3.fromRGB(203, 224, 232)
hint.TextScaled = true
hint.TextWrapped = true
hint.Parent = panel

local function updateHud()
	local collected = Workspace:GetAttribute("PrototypeMotesCollected") or 0
	local total = Workspace:GetAttribute("PrototypeMotesTotal") or 3
	local missionComplete = Workspace:GetAttribute("PrototypeMissionComplete") == true
	local playerComplete = player:GetAttribute("PrototypeCompleted") == true
	local seeds = player:GetAttribute("PrototypeSeeds") or 0

	if playerComplete then
		status.Text = "¡Expedición completada!"
		hint.Text = "Semillas de prueba: " .. seeds .. " — puedes volver al puerto."
	elseif missionComplete then
		status.Text = "¡El faro está encendido!"
		hint.Text = "Acércate al faro y usa el aviso de interacción para reclamar."
	else
		status.Text = "Reúne las luces: " .. collected .. " / " .. total
		hint.Text = "Acércate a una luz y usa el botón de interacción que aparece."
	end
end

Workspace:GetAttributeChangedSignal("PrototypeMotesCollected"):Connect(updateHud)
Workspace:GetAttributeChangedSignal("PrototypeMotesTotal"):Connect(updateHud)
Workspace:GetAttributeChangedSignal("PrototypeMissionComplete"):Connect(updateHud)
player:GetAttributeChangedSignal("PrototypeCompleted"):Connect(updateHud)
player:GetAttributeChangedSignal("PrototypeSeeds"):Connect(updateHud)

updateHud()
