local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Koordinat & Kecepatan dari script asli
local START_CFRAME = CFrame.new(Vector3.new(-1392.935791015625, 24.97999382019043, 564.7335205078125))
local FINISH_CFRAME = CFrame.new(Vector3.new(-1319.7447509765625, 6953.24853515625, 2909.230224609375))
local TWEEN_SPEED = 350
local WAIT_SECONDS = 25 * 60 -- 25 menit agar aman masuk leaderboard

-- Hapus UI lama jika script dijalankan ulang
if PlayerGui:FindFirstChild("RdbullxAssistantGui") then
	PlayerGui.RdbullxAssistantGui:Destroy()
end

-- Anti-AFK otomatis selama GUI aktif
local antiAfkConn = LocalPlayer.Idled:Connect(function()
	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end)
end)

-- Setup ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RdbullxAssistantGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local OuterFrame = Instance.new("Frame")
OuterFrame.Name = "OuterFrame"
OuterFrame.Size = UDim2.new(0, 250, 0, 224)
OuterFrame.Position = UDim2.new(0.5, -125, 0.2, 0)
OuterFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
OuterFrame.BorderSizePixel = 0
OuterFrame.Active = true
OuterFrame.Draggable = true
OuterFrame.Parent = ScreenGui

local OuterCorner = Instance.new("UICorner")
OuterCorner.CornerRadius = UDim.new(0, 12)
OuterCorner.Parent = OuterFrame

-- Tema gradasi ala Rdbullx (Merah - Biru Elektrik - Emas)
local BrandGradient = Instance.new("UIGradient")
BrandGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(225, 25, 55)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 110, 245)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 195, 35)),
})
BrandGradient.Parent = OuterFrame

local InnerFrame = Instance.new("Frame")
InnerFrame.Name = "InnerFrame"
InnerFrame.Size = UDim2.new(1, -4, 1, -4)
InnerFrame.Position = UDim2.new(0, 2, 0, 2)
InnerFrame.BackgroundColor3 = Color3.fromRGB(14, 17, 26)
InnerFrame.BorderSizePixel = 0
InnerFrame.Parent = OuterFrame

local InnerCorner = Instance.new("UICorner")
InnerCorner.CornerRadius = UDim.new(0, 10)
InnerCorner.Parent = InnerFrame

-- Header Title
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -44, 0, 26)
TitleLabel.Position = UDim2.new(0, 10, 0, 6)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Text = "Rdbullx Assistant"
TitleLabel.TextColor3 = Color3.fromRGB(245, 247, 255)
TitleLabel.Parent = InnerFrame

-- Tombol Close (X)
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 24, 0, 24)
CloseButton.Position = UDim2.new(1, -30, 0, 7)
CloseButton.BackgroundColor3 = Color3.fromRGB(35, 38, 52)
CloseButton.BorderSizePixel = 0
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 12
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 95, 105)
CloseButton.Parent = InnerFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

-- Box Status Bot
local StatusBox = Instance.new("Frame")
StatusBox.Size = UDim2.new(1, -20, 0, 38)
StatusBox.Position = UDim2.new(0, 10, 0, 36)
StatusBox.BackgroundColor3 = Color3.fromRGB(22, 26, 38)
StatusBox.BorderSizePixel = 0
StatusBox.Parent = InnerFrame

local StatusCorner = Instance.new("UICorner")
StatusCorner.CornerRadius = UDim.new(0, 8)
StatusCorner.Parent = StatusBox

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -14, 1, 0)
StatusLabel.Position = UDim2.new(0, 7, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.TextSize = 11
StatusLabel.TextWrapped = true
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Text = "Status: Standby (Anti-AFK Aktif)"
StatusLabel.TextColor3 = Color3.fromRGB(140, 220, 175)
StatusLabel.Parent = StatusBox

local function createButton(text, posY, accentColor)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -20, 0, 36)
	btn.Position = UDim2.new(0, 10, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(25, 30, 44)
	btn.BorderSizePixel = 0
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(240, 242, 250)
	btn.Parent = InnerFrame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1.3
	stroke.Color = accentColor or Color3.fromRGB(65, 75, 105)
	stroke.Parent = btn

	return btn, stroke
end

local AutoBotButton, AutoStroke = createButton("Auto Bot (Start + 25m + Finish)", 84, Color3.fromRGB(225, 45, 70))
local StartButton, StartStroke = createButton("Teleport Start (Manual)", 128, Color3.fromRGB(45, 125, 245))
local FinishButton, FinishStroke = createButton("Tween Finish (Manual)", 172, Color3.fromRGB(235, 180, 45))

-- State & Logika Gerakan
local activeTween = nil
local noclipConn = nil
local isAutoRunning = false

local function setStatus(text, color)
	StatusLabel.Text = "Status: " .. text
	StatusLabel.TextColor3 = color or Color3.fromRGB(140, 220, 175)
end

local function stopAllActions()
	isAutoRunning = false
	if activeTween then
		activeTween:Cancel()
		activeTween = nil
	end
	if noclipConn then
		noclipConn:Disconnect()
		noclipConn = nil
	end
	AutoBotButton.Text = "Auto Bot (Start + 25m + Finish)"
	FinishButton.Text = "Tween Finish (Manual)"
end

local function teleportToStart()
	local char = LocalPlayer.Character
	if char then
		char:PivotTo(START_CFRAME)
		return true
	end
	return false
end

local function runTweenToFinish(onComplete)
	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not char or not hrp then
		setStatus("Karakter tidak ditemukan", Color3.fromRGB(255, 100, 100))
		return
	end

	if hum then
		hum.Sit = false
	end

	local distance = (FINISH_CFRAME.Position - hrp.Position).Magnitude
	local duration = math.max(distance / TWEEN_SPEED, 0.5)

	FinishButton.Text = "Tweening... (Klik untuk Stop)"
	setStatus("Meluncur ke puncak (" .. math.floor(duration) .. " dtk)...", Color3.fromRGB(255, 205, 85))

	noclipConn = RunService.Stepped:Connect(function()
		if not char.Parent or not hrp.Parent then
			stopAllActions()
			return
		end
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end)

	activeTween = TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = FINISH_CFRAME })
	activeTween.Completed:Connect(function(playbackState)
		if noclipConn then
			noclipConn:Disconnect()
			noclipConn = nil
		end
		activeTween = nil
		FinishButton.Text = "Tween Finish (Manual)"

		if char.Parent then
			for _, part in ipairs(char:GetDescendants()) do
				if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
					part.CanCollide = true
				end
			end
		end

		if playbackState == Enum.PlaybackState.Completed then
			setStatus("Selesai! Sampai di Finish.", Color3.fromRGB(110, 240, 165))
			if onComplete then onComplete() end
		end
	end)
	activeTween:Play()
end

-- Event Tombol
StartButton.MouseButton1Click:Connect(function()
	stopAllActions()
	if teleportToStart() then
		setStatus("Berada di titik Start.", Color3.fromRGB(110, 185, 255))
	end
end)

FinishButton.MouseButton1Click:Connect(function()
	if activeTween then
		stopAllActions()
		setStatus("Tween dihentikan manual.", Color3.fromRGB(255, 165, 90))
		return
	end
	isAutoRunning = false
	AutoBotButton.Text = "Auto Bot (Start + 25m + Finish)"
	runTweenToFinish()
end)

AutoBotButton.MouseButton1Click:Connect(function()
	if isAutoRunning then
		stopAllActions()
		setStatus("Auto Bot dibatalkan.", Color3.fromRGB(255, 165, 90))
		return
	end

	stopAllActions()
	isAutoRunning = true
	AutoBotButton.Text = "Stop Auto Bot"

	if not teleportToStart() then
		isAutoRunning = false
		AutoBotButton.Text = "Auto Bot (Start + 25m + Finish)"
		setStatus("Gagal teleport ke Start.", Color3.fromRGB(255, 100, 100))
		return
	end

	task.spawn(function()
		local remaining = WAIT_SECONDS
		while remaining > 0 and isAutoRunning do
			local mins = math.floor(remaining / 60)
			local secs = remaining % 60
			setStatus(string.format("Bot menunggu timer: %02d:%02d", mins, secs), Color3.fromRGB(255, 205, 90))
			task.wait(1)
			remaining -= 1
		end

		if isAutoRunning then
			runTweenToFinish(function()
				isAutoRunning = false
				AutoBotButton.Text = "Auto Bot (Start + 25m + Finish)"
			end)
		end
	end)
end)

CloseButton.MouseButton1Click:Connect(function()
	stopAllActions()
	if antiAfkConn then
		antiAfkConn:Disconnect()
	end
	ScreenGui:Destroy()
end)