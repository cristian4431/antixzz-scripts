-- Painel antixzz | Delta Executor (FINAL FIXO)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = game.CoreGui

-- FRAME
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 340, 0, 440)
frame.Position = UDim2.new(0.33, 0, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Draggable = true
frame.BorderSizePixel = 0
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,10)

-- TÍTULO
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(30,30,30)
title.Text = "Criador: antixzz | TikTok: scripter.antixzz__"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.BorderSizePixel = 0

-- MINIMIZAR
local MinBtn = Instance.new("TextButton", frame)
MinBtn.Size = UDim2.new(0,30,0,30)
MinBtn.Position = UDim2.new(1,-35,0,5)
MinBtn.Text = "-"
MinBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
MinBtn.TextColor3 = Color3.new(1,1,1)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 18
MinBtn.BorderSizePixel = 0
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(1,0)

-- BOLINHA
local Bubble = Instance.new("TextButton", gui)
Bubble.Size = UDim2.new(0,50,0,50)
Bubble.Position = UDim2.new(1,-65,0.5,-25)
Bubble.BackgroundColor3 = Color3.fromRGB(0,0,0)
Bubble.Text = ""
Bubble.Visible = false
Bubble.Active = true
Bubble.Draggable = true
Bubble.BorderSizePixel = 0
Instance.new("UICorner", Bubble).CornerRadius = UDim.new(1,0)

MinBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
	Bubble.Visible = true
end)

Bubble.MouseButton1Click:Connect(function()
	frame.Visible = true
	Bubble.Visible = false
end)

-- FUNÇÃO BOTÃO
local function createButton(text, y)
	local btn = Instance.new("TextButton", frame)
	btn.Size = UDim2.new(0.9, 0, 0, 35)
	btn.Position = UDim2.new(0.05, 0, 0, y)
	btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
	btn.Text = text
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 14
	btn.BorderSizePixel = 0
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)
	return btn
end

-- BOTÕES
local FlyBtn     = createButton("Fly", 50)
local SpeedBtn   = createButton("Speed", 95)
local JumpBtn    = createButton("Jump", 140)
local InfJumpBtn = createButton("Infinite Jump : OFF", 185)
local NoclipBtn  = createButton("NoClip : OFF", 230)
local ESPBtn     = createButton("ESP : ON", 275)

-- LISTA TP
local listFrame = Instance.new("Frame", frame)
listFrame.Size = UDim2.new(0.9, 0, 0, 120)
listFrame.Position = UDim2.new(0.05, 0, 0, 320)
listFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
listFrame.BorderSizePixel = 0
Instance.new("UICorner", listFrame).CornerRadius = UDim.new(0,8)

local scroll = Instance.new("ScrollingFrame", listFrame)
scroll.Size = UDim2.new(1, -6, 1, -6)
scroll.Position = UDim2.new(0, 3, 0, 3)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.ScrollBarImageTransparency = 0.5
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0

Instance.new("UIListLayout", scroll).Padding = UDim.new(0,4)

local function tpToPlayer(plr)
	if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,2)
		end
	end
end

local function refreshList()
	for _,v in pairs(scroll:GetChildren()) do
		if v:IsA("TextButton") then v:Destroy() end
	end
	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local btn = Instance.new("TextButton", scroll)
			btn.Size = UDim2.new(1,0,0,28)
			btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
			btn.Text = plr.Name
			btn.TextColor3 = Color3.new(1,1,1)
			btn.Font = Enum.Font.Gotham
			btn.TextSize = 13
			btn.BorderSizePixel = 0
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0,6)
			btn.MouseButton1Click:Connect(function()
				tpToPlayer(plr)
			end)
		end
	end
end

Players.PlayerAdded:Connect(refreshList)
Players.PlayerRemoving:Connect(refreshList)
refreshList()

-- FUNÇÕES
FlyBtn.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-fly-45749"))()
end)

SpeedBtn.MouseButton1Click:Connect(function()
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = 50 end
end)

JumpBtn.MouseButton1Click:Connect(function()
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.JumpPower = 100 end
end)

-- INFINITE JUMP ON/OFF
local infJump = false
InfJumpBtn.MouseButton1Click:Connect(function()
	infJump = not infJump
	InfJumpBtn.Text = infJump and "Infinite Jump : ON" or "Infinite Jump : OFF"
end)

UIS.JumpRequest:Connect(function()
	if infJump then
		local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

-- NOCLIP ON/OFF
local noclip = false
NoclipBtn.MouseButton1Click:Connect(function()
	noclip = not noclip
	NoclipBtn.Text = noclip and "NoClip : ON" or "NoClip : OFF"
end)

RunService.Stepped:Connect(function()
	if noclip and LocalPlayer.Character then
		for _,v in pairs(LocalPlayer.Character:GetDescendants()) do
			if v:IsA("BasePart") then v.CanCollide = false end
		end
	end
end)

-- ESP ON/OFF
local ESPEnabled = true
local ESPObjects = {}

local function addESP(player)
	if player == LocalPlayer then return end
	local function apply(char)
		if not ESPEnabled then return end
		if char:FindFirstChild("ESP_Name") then return end
		local head = char:FindFirstChild("Head")
		if not head then return end

		local bill = Instance.new("BillboardGui", char)
		bill.Name = "ESP_Name"
		bill.Adornee = head
		bill.Size = UDim2.new(0,120,0,30)
		bill.StudsOffset = Vector3.new(0,2.5,0)
		bill.AlwaysOnTop = true

		local txt = Instance.new("TextLabel", bill)
		txt.Size = UDim2.new(1,0,1,0)
		txt.BackgroundTransparency = 1
		txt.Text = player.Name
		txt.TextColor3 = Color3.new(1,1,1)
		txt.TextStrokeTransparency = 0
		txt.Font = Enum.Font.GothamBold
		txt.TextSize = 14

		table.insert(ESPObjects, bill)
	end

	if player.Character then apply(player.Character) end
	player.CharacterAdded:Connect(function(c)
		task.wait(1)
		apply(c)
	end)
end

for _,p in pairs(Players:GetPlayers()) do
	addESP(p)
end
Players.PlayerAdded:Connect(addESP)

ESPBtn.MouseButton1Click:Connect(function()
	ESPEnabled = not ESPEnabled
	ESPBtn.Text = ESPEnabled and "ESP : ON" or "ESP : OFF"

	for _,obj in pairs(ESPObjects) do
		if obj then obj:Destroy() end
	end
	ESPObjects = {}

	if ESPEnabled then
		for _,p in pairs(Players:GetPlayers()) do
			addESP(p)
		end
	end
end)
