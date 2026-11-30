local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Configuración de velocidad
local DEFAULT_SPEED = 16
local SPEED_STEP = 4
local MIN_SPEED = 4
local MAX_SPEED = 200

local noclipEnabled = false
local currentSpeed = DEFAULT_SPEED
local noclipConnection = nil
local speedConnection = nil

local function getHumanoid()
	local character = player.Character or player.CharacterAdded:Wait()
	return character:FindFirstChildOfClass("Humanoid")
end

local function applySpeed()
	local humanoid = getHumanoid()
	if humanoid then
		humanoid.WalkSpeed = currentSpeed
	end
end

-- Mantener velocidad constante
speedConnection = RunService.Heartbeat:Connect(function()
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid and humanoid.WalkSpeed ~= currentSpeed then
		humanoid.WalkSpeed = currentSpeed
	end
end)

-- Activar o desactivar Noclip
local function setNoclip(state)
	noclipEnabled = state

	if noclipConnection then
		noclipConnection:Disconnect()
		noclipConnection = nil
	end

	if noclipEnabled then
		noclipConnection = RunService.Stepped:Connect(function()
			local character = player.Character
			if not character then return end

			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
		end)
	else
		local character = player.Character
		if character then
			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
					part.CanCollide = true
				end
			end
		end
	end
end

-- Reaplicar al reaparecer
player.CharacterAdded:Connect(function()
	task.wait(0.2)
	applySpeed()
	if noclipEnabled then
		setNoclip(true)
	end
end)

-- Interfaz móvil
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PantojaHubMobileGui"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Botón flotante para abrir/cerrar en celular
local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "MobileToggleBtn"
toggleBtn.Size = UDim2.new(0, 48, 0, 48)
toggleBtn.Position = UDim2.new(0, 14, 0.35, 0)
toggleBtn.BackgroundColor3 = Color3.fromRGB(32, 35, 44)
toggleBtn.Text = "P"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.TextSize = 20
toggleBtn.Font = Enum.Font.GothamBlack
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(1, 0)
toggleCorner.Parent = toggleBtn

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = Color3.fromRGB(80, 140, 255)
toggleStroke.Thickness = 2
toggleStroke.Parent = toggleBtn

-- Panel principal compacto y táctil
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 230, 0, 182)
mainFrame.Position = UDim2.new(0.5, -115, 0.5, -91)
mainFrame.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(65, 70, 88)
stroke.Thickness = 1.5
stroke.Parent = mainFrame

-- Barra superior
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 36)
topBar.BackgroundColor3 = Color3.fromRGB(32, 35, 44)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 12)
topCorner.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -44, 1, 0)
titleLabel.Position = UDim2.new(0, 12, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "PANTOJA HUB"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 15
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -33, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(170, 55, 65)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 14
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 7)
closeCorner.Parent = closeBtn

-- Contenedor táctil
local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -20, 1, -46)
contentFrame.Position = UDim2.new(0, 10, 0, 42)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

-- Botón grande de Noclip
local noclipBtn = Instance.new("TextButton")
noclipBtn.Size = UDim2.new(1, 0, 0, 44)
noclipBtn.Position = UDim2.new(0, 0, 0, 0)
noclipBtn.BackgroundColor3 = Color3.fromRGB(170, 55, 65)
noclipBtn.Text = "NOCLIP: OFF"
noclipBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
noclipBtn.TextSize = 15
noclipBtn.Font = Enum.Font.GothamBold
noclipBtn.Parent = contentFrame

local noclipCorner = Instance.new("UICorner")
noclipCorner.CornerRadius = UDim.new(0, 9)
noclipCorner.Parent = noclipBtn

-- Texto de velocidad actual
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, 0, 0, 26)
speedLabel.Position = UDim2.new(0, 0, 0, 48)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "SPEED: " .. tostring(currentSpeed)
speedLabel.TextColor3 = Color3.fromRGB(225, 230, 240)
speedLabel.TextSize = 15
speedLabel.Font = Enum.Font.GothamBold
speedLabel.Parent = contentFrame

-- Botones grandes para subir, resetear y bajar velocidad
local minusBtn = Instance.new("TextButton")
minusBtn.Size = UDim2.new(0.31, -3, 0, 44)
minusBtn.Position = UDim2.new(0, 0, 0, 78)
minusBtn.BackgroundColor3 = Color3.fromRGB(48, 54, 70)
minusBtn.Text = "- SPD"
minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minusBtn.TextSize = 14
minusBtn.Font = Enum.Font.GothamBold
minusBtn.Parent = contentFrame

local minusCorner = Instance.new("UICorner")
minusCorner.CornerRadius = UDim.new(0, 9)
minusCorner.Parent = minusBtn

local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(0.34, -4, 0, 44)
resetBtn.Position = UDim2.new(0.33, 0, 0, 78)
resetBtn.BackgroundColor3 = Color3.fromRGB(68, 76, 98)
resetBtn.Text = "16"
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBtn.TextSize = 15
resetBtn.Font = Enum.Font.GothamBold
resetBtn.Parent = contentFrame

local resetCorner = Instance.new("UICorner")
resetCorner.CornerRadius = UDim.new(0, 9)
resetCorner.Parent = resetBtn

local plusBtn = Instance.new("TextButton")
plusBtn.Size = UDim2.new(0.31, -3, 0, 44)
plusBtn.Position = UDim2.new(0.69, 3, 0, 78)
plusBtn.BackgroundColor3 = Color3.fromRGB(40, 145, 95)
plusBtn.Text = "+ SPD"
plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
plusBtn.TextSize = 14
plusBtn.Font = Enum.Font.GothamBold
plusBtn.Parent = contentFrame

local plusCorner = Instance.new("UICorner")
plusCorner.CornerRadius = UDim.new(0, 9)
plusCorner.Parent = plusBtn

local function updateUI()
	if noclipEnabled then
		noclipBtn.Text = "NOCLIP: ON"
		noclipBtn.BackgroundColor3 = Color3.fromRGB(40, 145, 95)
	else
		noclipBtn.Text = "NOCLIP: OFF"
		noclipBtn.BackgroundColor3 = Color3.fromRGB(170, 55, 65)
	end

	speedLabel.Text = "SPEED: " .. tostring(currentSpeed)
end

noclipBtn.MouseButton1Click:Connect(function()
	setNoclip(not noclipEnabled)
	updateUI()
end)

plusBtn.MouseButton1Click:Connect(function()
	currentSpeed = math.clamp(currentSpeed + SPEED_STEP, MIN_SPEED, MAX_SPEED)
	applySpeed()
	updateUI()
end)

minusBtn.MouseButton1Click:Connect(function()
	currentSpeed = math.clamp(currentSpeed - SPEED_STEP, MIN_SPEED, MAX_SPEED)
	applySpeed()
	updateUI()
end)

resetBtn.MouseButton1Click:Connect(function()
	currentSpeed = DEFAULT_SPEED
	applySpeed()
	updateUI()
end)

closeBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
end)

toggleBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)

applySpeed()
updateUI()
