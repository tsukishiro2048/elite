-- Islas Cambiantes — first vertical-slice HUD.
-- Presentation only: mission progress and rewards are written by server scripts.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local oldGui = playerGui:FindFirstChild("IslasCambiantesHUD")
if oldGui then
	oldGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "IslasCambiantesHUD"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = false
screenGui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Name = "StatusPanel"
panel.AnchorPoint = Vector2.new(0.5, 0)
panel.Position = UDim2.new(0.5, 0, 0, 12)
panel.Size = UDim2.new(0.92, 0, 0, 142)
panel.BackgroundColor3 = Color3.fromRGB(18, 39, 55)
panel.BackgroundTransparency = 0.08
panel.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = panel

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(92, 202, 194)
stroke.Transparency = 0.55
stroke.Thickness = 1
stroke.Parent = panel

local function makeLabel(name, y, height, font, color)
	local label = Instance.new("TextLabel")
	label.Name = name
	label.Position = UDim2.new(0, 12, 0, y)
	label.Size = UDim2.new(1, -24, 0, height)
	label.BackgroundTransparency = 1
	label.Font = font
	label.TextColor3 = color
	label.TextScaled = true
	label.TextWrapped = true
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = panel
	return label
end

local title = makeLabel("Title", 6, 20, Enum.Font.GothamBold, Color3.fromRGB(130, 231, 220))
title.Text = "ISLAS CAMBIANTES"

local status = makeLabel("Status", 29, 34, Enum.Font.GothamBold, Color3.fromRGB(255, 255, 255))
local hint = makeLabel("Hint", 67, 45, Enum.Font.Gotham, Color3.fromRGB(224, 234, 239))
local footer = makeLabel("Footer", 115, 20, Enum.Font.GothamMedium, Color3.fromRGB(255, 215, 137))

local toast = Instance.new("TextLabel")
toast.Name = "ActionToast"
toast.AnchorPoint = Vector2.new(0.5, 0)
toast.Position = UDim2.new(0.5, 0, 0, 162)
toast.Size = UDim2.new(0.88, 0, 0, 44)
toast.BackgroundColor3 = Color3.fromRGB(18, 39, 55)
toast.BackgroundTransparency = 1
toast.Font = Enum.Font.GothamBold
toast.TextColor3 = Color3.fromRGB(255, 226, 143)
toast.TextTransparency = 1
toast.TextScaled = true
toast.TextWrapped = true
toast.Visible = false
toast.Parent = screenGui

local toastCorner = Instance.new("UICorner")
toastCorner.CornerRadius = UDim.new(0, 12)
toastCorner.Parent = toast

local toastStroke = Instance.new("UIStroke")
toastStroke.Color = Color3.fromRGB(255, 211, 115)
toastStroke.Transparency = 0.45
toastStroke.Thickness = 1
toastStroke.Parent = toast

local toastSequence = 0
local activeToastTween = nil
local function showToast(message)
	if type(message) ~= "string" or message == "" then
		return
	end

	toastSequence += 1
	local sequence = toastSequence
	if activeToastTween then
		activeToastTween:Cancel()
		activeToastTween = nil
	end

	toast.Text = message
	toast.Visible = true
	toast.Position = UDim2.new(0.5, 0, 0, 158)
	toast.BackgroundTransparency = 0.12
	toast.TextTransparency = 0

	activeToastTween = TweenService:Create(toast, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = UDim2.new(0.5, 0, 0, 162),
	})
	activeToastTween:Play()

	task.delay(2.3, function()
		if sequence ~= toastSequence or not toast.Parent then
			return
		end
		local fade = TweenService:Create(toast, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			BackgroundTransparency = 1,
			TextTransparency = 1,
			Position = UDim2.new(0.5, 0, 0, 154),
		})
		activeToastTween = fade
		fade:Play()
		fade.Completed:Wait()
		if sequence == toastSequence then
			activeToastTween = nil
			toast.Visible = false
		end
	end)
end

local function getAttribute(instance, name, fallback)
	local value = instance:GetAttribute(name)
	if value == nil then
		return fallback
	end
	return value
end

local function updateHud()
	local state = getAttribute(Workspace, "MissionState", "Port")
	local notice = getAttribute(Workspace, "MissionNotice", "")
	local beaconsLit = getAttribute(Workspace, "BeaconsLit", 0)
	local beaconsTotal = getAttribute(Workspace, "BeaconsTotal", 3)
	local canExtract = getAttribute(Workspace, "MissionCanExtract", false)
	local isParticipant = getAttribute(player, "MissionParticipant", false)
	local carrying = getAttribute(player, "CarryingLight", false)
	local sessionSeeds = getAttribute(player, "SessionSeeds", 0)
	local playerHint = getAttribute(player, "MissionHint", "")

	if state == "Port" then
		status.Text = "Puerto de Bruma"
		hint.Text = notice ~= "" and notice or "Acércate al tablón y elige Reavivar los faros cuando estés listo."
		footer.Text = "Semillas de sesión: " .. tostring(sessionSeeds)
	elseif state == "Expedition" and isParticipant then
		status.Text = "Balizas encendidas: " .. beaconsLit .. " / " .. beaconsTotal
		if canExtract then
			hint.Text = playerHint ~= "" and playerHint or "Las tres balizas brillan. Acércate a la salida para cerrar la expedición."
		elseif playerHint ~= "" then
			hint.Text = playerHint
		elseif carrying then
			hint.Text = "Llevas una luz. Busca una baliza apagada y usa el aviso para entregarla."
		else
			hint.Text = "Ve al oeste a la isla de luces. Después cruza al santuario del este para entregar cada luz."
		end
		footer.Text = "Luz en mano: " .. (carrying and "Sí" or "No") .. "   ·   Semillas: " .. tostring(sessionSeeds)
	elseif state == "Summary" and isParticipant then
		status.Text = "¡Expedición completada!"
		hint.Text = playerHint ~= "" and playerHint or "Usa el portal de regreso para volver al puerto. No se inicia otra misión automáticamente."
		footer.Text = "+" .. tostring(getAttribute(player, "LastMissionReward", 5)) .. " semillas   ·   Total de sesión: " .. tostring(sessionSeeds)
	elseif state == "Expedition" then
		status.Text = "Expedición en curso"
		hint.Text = playerHint ~= "" and playerHint or "No formas parte de esta expedición. Puedes esperar en el puerto hasta que termine."
		footer.Text = "Semillas de sesión: " .. tostring(sessionSeeds)
	elseif state == "Summary" then
		status.Text = "El grupo está regresando"
		hint.Text = playerHint ~= "" and playerHint or "Tu parte terminó. Espera en el puerto hasta que las demás personas regresen."
		footer.Text = "Semillas de sesión: " .. tostring(sessionSeeds)
	else
		status.Text = "Puerto de Bruma"
		hint.Text = "Acércate al tablón para iniciar una expedición."
		footer.Text = "Semillas de sesión: " .. tostring(sessionSeeds)
	end
end

local workspaceAttributes = {
	"MissionState",
	"MissionNotice",
	"BeaconsLit",
	"BeaconsTotal",
	"MissionCanExtract",
}
for _, attributeName in ipairs(workspaceAttributes) do
	Workspace:GetAttributeChangedSignal(attributeName):Connect(updateHud)
end

local playerAttributes = {
	"MissionParticipant",
	"CarryingLight",
	"SessionSeeds",
	"MissionHint",
	"MissionToast",
	"LastMissionReward",
}
for _, attributeName in ipairs(playerAttributes) do
	player:GetAttributeChangedSignal(attributeName):Connect(updateHud)
end

player:GetAttributeChangedSignal("MissionToast"):Connect(function()
	showToast(getAttribute(player, "MissionToast", ""))
end)

updateHud()
