local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ลบของเก่าออกก่อนถ้ามี
local oldGui = playerGui:FindFirstChild("ErrorScreenGui")
if oldGui then
	oldGui:Destroy()
end

-- สร้าง ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ErrorScreenGui"
screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 999999
screenGui.Parent = playerGui

-- พื้นหลังสีดำเต็มจอ
local backdrop = Instance.new("Frame")
backdrop.Name = "Backdrop"
backdrop.Size = UDim2.fromScale(1, 1)
backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
backdrop.BackgroundTransparency = 1
backdrop.BorderSizePixel = 0
backdrop.Parent = screenGui

-- กล่องข้อความตรงกลาง
local card = Instance.new("Frame")
card.Name = "ErrorCard"
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.Position = UDim2.fromScale(0.5, 0.5)
card.Size = UDim2.new(0, 420, 0, 190)
card.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
card.BackgroundTransparency = 0.1
card.BorderSizePixel = 0
card.Parent = backdrop

local cardCorner = Instance.new("UICorner")
cardCorner.CornerRadius = UDim.new(0, 16)
cardCorner.Parent = card

local cardStroke = Instance.new("UIStroke")
cardStroke.Color = Color3.fromRGB(255, 65, 85)
cardStroke.Thickness = 2
cardStroke.Parent = card

-- หัวข้อ ERROR
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -32, 0, 44)
titleLabel.Position = UDim2.new(0, 16, 0, 18)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.Text = "ERROR"
titleLabel.TextColor3 = Color3.fromRGB(255, 75, 95)
titleLabel.TextSize = 32
titleLabel.TextXAlignment = Enum.TextXAlignment.Center
titleLabel.Parent = card

-- ข้อความหลัก
local msgLabel = Instance.new("TextLabel")
msgLabel.Size = UDim2.new(1, -32, 0, 56)
msgLabel.Position = UDim2.new(0, 16, 0, 66)
msgLabel.BackgroundTransparency = 1
msgLabel.Font = Enum.Font.GothamBold
msgLabel.Text = "error สคริปผิดพลาด"
msgLabel.TextColor3 = Color3.fromRGB(245, 245, 250)
msgLabel.TextSize = 22
msgLabel.TextWrapped = true
msgLabel.TextXAlignment = Enum.TextXAlignment.Center
msgLabel.Parent = card

-- ปุ่มปิดหน้าต่าง
local closeBtn = Instance.new("TextButton")
closeBtn.AnchorPoint = Vector2.new(0.5, 1)
closeBtn.Position = UDim2.new(0.5, 0, 1, -18)
closeBtn.Size = UDim2.new(0, 150, 0, 38)
closeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Text = "ปิดหน้าต่าง"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 15
closeBtn.AutoButtonColor = true
closeBtn.Parent = card

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 10)
btnCorner.Parent = closeBtn

local btnStroke = Instance.new("UIStroke")
btnStroke.Color = Color3.fromRGB(255, 75, 95)
btnStroke.Thickness = 1
btnStroke.Parent = closeBtn

-- แอนิเมชันเฟดเข้า
TweenService:Create(
	backdrop,
	TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	{ BackgroundTransparency = 0.05 }
):Play()

-- ปิดหน้าต่าง
closeBtn.MouseButton1Click:Connect(function()
	local tween = TweenService:Create(
		backdrop,
		TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{ BackgroundTransparency = 1 }
	)
	tween:Play()
	tween.Completed:Wait()
	screenGui:Destroy()
end)
