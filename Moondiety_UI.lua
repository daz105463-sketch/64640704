--[[
	Moondiety UI - Visual Only (No Features)
	Made to match the interface from the video
	Put this in a LocalScript inside StarterGui or StarterPlayerScripts
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Clean old
if playerGui:FindFirstChild("MoondietyUI") then
	playerGui.MoondietyUI:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MoondietyUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Colors
local bgDark = Color3.fromRGB(8, 5, 10)
local bgPanel = Color3.fromRGB(18, 8, 14)
local bgSide = Color3.fromRGB(13, 6, 9)
local accent = Color3.fromRGB(255, 45, 85)
local accentSoft = Color3.fromRGB(255, 107, 138)
local textMain = Color3.fromRGB(230, 230, 230)
local textDim = Color3.fromRGB(120, 120, 120)

-------------------------------------------------
-- LOADING SCREEN
-------------------------------------------------
local loading = Instance.new("Frame")
loading.Name = "Loading"
loading.Size = UDim2.new(1, 0, 1, 0)
loading.BackgroundColor3 = Color3.fromRGB(5, 3, 6)
loading.BorderSizePixel = 0
loading.Parent = screenGui

local loadingGradient = Instance.new("UIGradient")
loadingGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(43, 10, 26)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 4, 8))
}
loadingGradient.Rotation = 90
loadingGradient.Parent = loading

-- Logo Circle
local logoCircle = Instance.new("Frame")
logoCircle.Size = UDim2.new(0, 90, 0, 90)
logoCircle.Position = UDim2.new(0.5, -45, 0.38, -45)
logoCircle.BackgroundColor3 = accent
logoCircle.BorderSizePixel = 0
logoCircle.Parent = loading

local logoCorner = Instance.new("UICorner")
logoCorner.CornerRadius = UDim.new(1, 0)
logoCorner.Parent = logoCircle

local logoStroke = Instance.new("UIStroke")
logoStroke.Color = accent
logoStroke.Transparency = 0.6
logoStroke.Thickness = 3
logoStroke.Parent = logoCircle

local logoText = Instance.new("TextLabel")
logoText.Size = UDim2.new(1, 0, 1, 0)
logoText.BackgroundTransparency = 1
logoText.Text = "M"
logoText.TextColor3 = Color3.new(1, 1, 1)
logoText.TextSize = 42
logoText.Font = Enum.Font.GothamBold
logoText.Parent = logoCircle

-- Titles
local title = Instance.new("TextLabel")
title.Size = UDim2.new(0, 300, 0, 32)
title.Position = UDim2.new(0.5, -150, 0.38, 60)
title.BackgroundTransparency = 1
title.Text = "MOONDIETY"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 26
title.Font = Enum.Font.GothamBold
title.Parent = loading

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(0, 300, 0, 20)
sub.Position = UDim2.new(0.5, -150, 0.38, 92)
sub.BackgroundTransparency = 1
sub.Text = "LOADING INTERFACE"
sub.TextColor3 = accentSoft
sub.TextSize = 12
sub.Font = Enum.Font.Gotham
sub.Parent = loading

-- Progress Bar
local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0, 320, 0, 4)
barBg.Position = UDim2.new(0.5, -160, 0.38, 140)
barBg.BackgroundColor3 = Color3.fromRGB(26, 10, 18)
barBg.BorderSizePixel = 0
barBg.Parent = loading

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(1, 0)
barCorner.Parent = barBg

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = accent
barFill.BorderSizePixel = 0
barFill.Parent = barBg

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(1, 0)
fillCorner.Parent = barFill

local status = Instance.new("TextLabel")
status.Size = UDim2.new(0, 220, 0, 18)
status.Position = UDim2.new(0.5, -160, 0.38, 152)
status.BackgroundTransparency = 1
status.Text = "Fetching Fling Things and People..."
status.TextColor3 = textDim
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = loading

local percent = Instance.new("TextLabel")
percent.Size = UDim2.new(0, 50, 0, 18)
percent.Position = UDim2.new(0.5, 110, 0.38, 152)
percent.BackgroundTransparency = 1
percent.Text = "0%"
percent.TextColor3 = accentSoft
percent.TextSize = 12
percent.Font = Enum.Font.Gotham
percent.TextXAlignment = Enum.TextXAlignment.Right
percent.Parent = loading

local boot = Instance.new("TextLabel")
boot.Size = UDim2.new(0, 400, 0, 16)
boot.Position = UDim2.new(0.5, -200, 1, -50)
boot.BackgroundTransparency = 1
boot.Text = "SECURE BOOT | FLING THINGS AND PEOPLE"
boot.TextColor3 = Color3.fromRGB(60, 60, 60)
boot.TextSize = 11
boot.Font = Enum.Font.Gotham
boot.Parent = loading

-------------------------------------------------
-- MAIN UI
-------------------------------------------------
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(1, 0, 1, 0)
main.BackgroundTransparency = 1
main.Visible = false
main.Parent = screenGui

-- Top Bar
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(0, 160, 0, 32)
topBar.Position = UDim2.new(0.5, -80, 0, 14)
topBar.BackgroundColor3 = Color3.fromRGB(22, 10, 16)
topBar.BorderSizePixel = 0
topBar.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(1, 0)
topCorner.Parent = topBar

local topStroke = Instance.new("UIStroke")
topStroke.Color = Color3.fromRGB(58, 26, 40)
topStroke.Thickness = 1
topStroke.Parent = topBar

local topDot = Instance.new("Frame")
topDot.Size = UDim2.new(0, 8, 0, 8)
topDot.Position = UDim2.new(0, 14, 0.5, -4)
topDot.BackgroundColor3 = accent
topDot.BorderSizePixel = 0
topDot.Parent = topBar

local dotCorner = Instance.new("UICorner")
dotCorner.CornerRadius = UDim.new(1, 0)
dotCorner.Parent = topDot

local topText = Instance.new("TextLabel")
topText.Size = UDim2.new(1, -30, 1, 0)
topText.Position = UDim2.new(0, 28, 0, 0)
topText.BackgroundTransparency = 1
topText.Text = "Moondiety"
topText.TextColor3 = Color3.new(1, 1, 1)
topText.TextSize = 13
topText.Font = Enum.Font.GothamBold
topText.TextXAlignment = Enum.TextXAlignment.Left
topText.Parent = topBar

-- Floating M Button
local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0, 50, 0, 50)
floatBtn.Position = UDim2.new(0, 22, 0.5, -25)
floatBtn.BackgroundColor3 = Color3.fromRGB(22, 10, 16)
floatBtn.Text = "M"
floatBtn.TextColor3 = accent
floatBtn.TextSize = 22
floatBtn.Font = Enum.Font.GothamBold
floatBtn.BorderSizePixel = 0
floatBtn.Parent = main

local floatCorner = Instance.new("UICorner")
floatCorner.CornerRadius = UDim.new(0, 14)
floatCorner.Parent = floatBtn

local floatStroke = Instance.new("UIStroke")
floatStroke.Color = accent
floatStroke.Thickness = 2
floatStroke.Parent = floatBtn

-- Main Panel
local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.new(0, 740, 0, 460)
panel.Position = UDim2.new(0.5, -370, 0.5, -230)
panel.BackgroundColor3 = bgPanel
panel.BorderSizePixel = 0
panel.Parent = main

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 16)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(58, 26, 40)
panelStroke.Thickness = 1
panelStroke.Parent = panel

-- Sidebar
local side = Instance.new("Frame")
side.Size = UDim2.new(0, 155, 1, 0)
side.BackgroundColor3 = bgSide
side.BorderSizePixel = 0
side.Parent = panel

local sideCorner = Instance.new("UICorner")
sideCorner.CornerRadius = UDim.new(0, 16)
sideCorner.Parent = side

local sideItems = {"⚔  Combat", "✨  Auras", "🎯  Target", "🖥  Server", "🛡  Invincibility"}
local sideButtons = {}

for i, name in ipairs(sideItems) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 40)
	btn.Position = UDim2.new(0, 0, 0, 12 + (i-1)*42)
	btn.BackgroundTransparency = 1
	btn.Text = name
	btn.TextColor3 = textDim
	btn.TextSize = 13
	btn.Font = Enum.Font.Gotham
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Parent = side

	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 16)
	pad.Parent = btn

	sideButtons[i] = btn

	btn.MouseButton1Click:Connect(function()
		for _, b in ipairs(sideButtons) do
			b.TextColor3 = textDim
			b.BackgroundTransparency = 1
		end
		btn.TextColor3 = accentSoft
		btn.BackgroundColor3 = Color3.fromRGB(40, 10, 20)
		btn.BackgroundTransparency = 0.6
	end)
end

-- default active
sideButtons[1].TextColor3 = accentSoft
sideButtons[1].BackgroundColor3 = Color3.fromRGB(40, 10, 20)
sideButtons[1].BackgroundTransparency = 0.6

-- Content
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -155, 1, 0)
content.Position = UDim2.new(0, 155, 0, 0)
content.BackgroundTransparency = 1
content.Parent = panel

-- Header
local head = Instance.new("Frame")
head.Size = UDim2.new(1, -30, 0, 50)
head.Position = UDim2.new(0, 15, 0, 12)
head.BackgroundTransparency = 1
head.Parent = content

local sLogo = Instance.new("Frame")
sLogo.Size = UDim2.new(0, 34, 0, 34)
sLogo.BackgroundColor3 = accent
sLogo.BorderSizePixel = 0
sLogo.Parent = head

local sLogoCorner = Instance.new("UICorner")
sLogoCorner.CornerRadius = UDim.new(1, 0)
sLogoCorner.Parent = sLogo

local sLogoText = Instance.new("TextLabel")
sLogoText.Size = UDim2.new(1, 0, 1, 0)
sLogoText.BackgroundTransparency = 1
sLogoText.Text = "M"
sLogoText.TextColor3 = Color3.new(1, 1, 1)
sLogoText.TextSize = 15
sLogoText.Font = Enum.Font.GothamBold
sLogoText.Parent = sLogo

local headTitle = Instance.new("TextLabel")
headTitle.Size = UDim2.new(0, 200, 0, 20)
headTitle.Position = UDim2.new(0, 44, 0, 2)
headTitle.BackgroundTransparency = 1
headTitle.Text = "Moondiety"
headTitle.TextColor3 = Color3.new(1, 1, 1)
headTitle.TextSize = 17
headTitle.Font = Enum.Font.GothamBold
headTitle.TextXAlignment = Enum.TextXAlignment.Left
headTitle.Parent = head

local headBy = Instance.new("TextLabel")
headBy.Size = UDim2.new(0, 200, 0, 16)
headBy.Position = UDim2.new(0, 44, 0, 22)
headBy.BackgroundTransparency = 1
headBy.Text = "MADE BY JIGGLYPUFFMC"
headBy.TextColor3 = accentSoft
headBy.TextSize = 10
headBy.Font = Enum.Font.Gotham
headBy.TextXAlignment = Enum.TextXAlignment.Left
headBy.Parent = head

-- Helper to create section + rows
local function createSection(parent, titleText, yPos)
	local sec = Instance.new("Frame")
	sec.Size = UDim2.new(1, -30, 0, 0)
	sec.Position = UDim2.new(0, 15, 0, yPos)
	sec.BackgroundTransparency = 1
	sec.AutomaticSize = Enum.AutomaticSize.Y
	sec.Parent = parent

	local secTitle = Instance.new("TextLabel")
	secTitle.Size = UDim2.new(1, 0, 0, 18)
	secTitle.BackgroundTransparency = 1
	secTitle.Text = titleText
	secTitle.TextColor3 = accentSoft
	secTitle.TextSize = 11
	secTitle.Font = Enum.Font.GothamBold
	secTitle.TextXAlignment = Enum.TextXAlignment.Left
	secTitle.Parent = sec

	return sec
end

local function createRow(parent, label, y, hasToggle, hasInput, inputValue)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 34)
	row.Position = UDim2.new(0, 0, 0, y)
	row.BackgroundColor3 = Color3.fromRGB(26, 10, 18)
	row.BorderSizePixel = 0
	row.Parent = parent

	local rowCorner = Instance.new("UICorner")
	rowCorner.CornerRadius = UDim.new(0, 8)
	rowCorner.Parent = row

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0.6, 0, 1, 0)
	lbl.Position = UDim2.new(0, 12, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = textMain
	lbl.TextSize = 13
	lbl.Font = Enum.Font.Gotham
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = row

	if hasToggle then
		local tog = Instance.new("TextButton")
		tog.Size = UDim2.new(0, 38, 0, 20)
		tog.Position = UDim2.new(1, -50, 0.5, -10)
		tog.BackgroundColor3 = Color3.fromRGB(42, 21, 32)
		tog.Text = ""
		tog.BorderSizePixel = 0
		tog.Parent = row

		local togCorner = Instance.new("UICorner")
		togCorner.CornerRadius = UDim.new(1, 0)
		togCorner.Parent = tog

		local circle = Instance.new("Frame")
		circle.Size = UDim2.new(0, 16, 0, 16)
		circle.Position = UDim2.new(0, 2, 0.5, -8)
		circle.BackgroundColor3 = Color3.fromRGB(85, 85, 85)
		circle.BorderSizePixel = 0
		circle.Parent = tog

		local cCorner = Instance.new("UICorner")
		cCorner.CornerRadius = UDim.new(1, 0)
		cCorner.Parent = circle

		local on = false
		tog.MouseButton1Click:Connect(function()
			on = not on
			if on then
				tog.BackgroundColor3 = accent
				circle.Position = UDim2.new(1, -18, 0.5, -8)
				circle.BackgroundColor3 = Color3.new(1, 1, 1)
			else
				tog.BackgroundColor3 = Color3.fromRGB(42, 21, 32)
				circle.Position = UDim2.new(0, 2, 0.5, -8)
				circle.BackgroundColor3 = Color3.fromRGB(85, 85, 85)
			end
		end)
	end

	if hasInput then
		local box = Instance.new("TextBox")
		box.Size = UDim2.new(0, 68, 0, 24)
		box.Position = UDim2.new(1, -80, 0.5, -12)
		box.BackgroundColor3 = Color3.fromRGB(13, 6, 9)
		box.Text = tostring(inputValue or 0)
		box.TextColor3 = Color3.new(1, 1, 1)
		box.TextSize = 13
		box.Font = Enum.Font.Gotham
		box.BorderSizePixel = 0
		box.Parent = row

		local boxCorner = Instance.new("UICorner")
		boxCorner.CornerRadius = UDim.new(0, 6)
		boxCorner.Parent = box

		local boxStroke = Instance.new("UIStroke")
		boxStroke.Color = Color3.fromRGB(58, 26, 40)
		boxStroke.Thickness = 1
		boxStroke.Parent = box
	end

	return row
end

-- Sections
local y = 70
local s1 = createSection(content, "STRENGTH", y)
createRow(s1, "Super Strength", 22, true, false)
createRow(s1, "Strength", 60, false, true, 400)

y = 160
local s2 = createSection(content, "OTHERS", y)
createRow(s2, "Burn Grab", 22, true, false)
createRow(s2, "Ragdoll Grab", 60, true, false)

y = 250
local s3 = createSection(content, "REMOVE LIMBS", y)
createRow(s3, "Remove Limb", 22, true, false)
createRow(s3, "Select Limb", 60, false, false) -- simple for now

y = 340
local s4 = createSection(content, "PERSPECTIVE", y)
createRow(s4, "Perspective Grab", 22, true, false)
createRow(s4, "Speed", 60, false, true, 50)

-- Notification
local notif = Instance.new("Frame")
notif.Size = UDim2.new(0, 270, 0, 80)
notif.Position = UDim2.new(1, -300, 0, 70)
notif.BackgroundColor3 = Color3.fromRGB(22, 10, 16)
notif.BorderSizePixel = 0
notif.Parent = main

local notifCorner = Instance.new("UICorner")
notifCorner.CornerRadius = UDim.new(0, 10)
notifCorner.Parent = notif

local notifStroke = Instance.new("UIStroke")
notifStroke.Color = Color3.fromRGB(58, 26, 40)
notifStroke.Thickness = 1
notifStroke.Parent = notif

local notifX = Instance.new("TextButton")
notifX.Size = UDim2.new(0, 24, 0, 24)
notifX.Position = UDim2.new(1, -28, 0, 4)
notifX.BackgroundTransparency = 1
notifX.Text = "×"
notifX.TextColor3 = Color3.fromRGB(100, 100, 100)
notifX.TextSize = 16
notifX.Font = Enum.Font.GothamBold
notifX.Parent = notif
notifX.MouseButton1Click:Connect(function()
	notif.Visible = false
end)

local notifIcon = Instance.new("Frame")
notifIcon.Size = UDim2.new(0, 20, 0, 20)
notifIcon.Position = UDim2.new(0, 12, 0, 12)
notifIcon.BackgroundColor3 = accent
notifIcon.BorderSizePixel = 0
notifIcon.Parent = notif

local niCorner = Instance.new("UICorner")
niCorner.CornerRadius = UDim.new(1, 0)
niCorner.Parent = notifIcon

local niText = Instance.new("TextLabel")
niText.Size = UDim2.new(1, 0, 1, 0)
niText.BackgroundTransparency = 1
niText.Text = "M"
niText.TextColor3 = Color3.new(1, 1, 1)
niText.TextSize = 10
niText.Font = Enum.Font.GothamBold
niText.Parent = notifIcon

local notifTitle = Instance.new("TextLabel")
notifTitle.Size = UDim2.new(1, -50, 0, 18)
notifTitle.Position = UDim2.new(0, 38, 0, 12)
notifTitle.BackgroundTransparency = 1
notifTitle.Text = "AUTO PANIC MODE"
notifTitle.TextColor3 = accentSoft
notifTitle.TextSize = 12
notifTitle.Font = Enum.Font.GothamBold
notifTitle.TextXAlignment = Enum.TextXAlignment.Left
notifTitle.Parent = notif

local notifDesc = Instance.new("TextLabel")
notifDesc.Size = UDim2.new(1, -24, 0, 40)
notifDesc.Position = UDim2.new(0, 12, 0, 34)
notifDesc.BackgroundTransparency = 1
notifDesc.Text = "Activated! Ping exceeded the safety threshold. All active toggles have been disabled."
notifDesc.TextColor3 = textDim
notifDesc.TextSize = 11
notifDesc.Font = Enum.Font.Gotham
notifDesc.TextWrapped = true
notifDesc.TextXAlignment = Enum.TextXAlignment.Left
notifDesc.TextYAlignment = Enum.TextYAlignment.Top
notifDesc.Parent = notif

-- Keybinds box
local keys = Instance.new("Frame")
keys.Size = UDim2.new(0, 175, 0, 50)
keys.Position = UDim2.new(1, -205, 0, 165)
keys.BackgroundColor3 = Color3.fromRGB(22, 10, 16)
keys.BorderSizePixel = 0
keys.Parent = main

local keysCorner = Instance.new("UICorner")
keysCorner.CornerRadius = UDim.new(0, 10)
keysCorner.Parent = keys

local keysStroke = Instance.new("UIStroke")
keysStroke.Color = Color3.fromRGB(58, 26, 40)
keysStroke.Thickness = 1
keysStroke.Parent = keys

local keysTitle = Instance.new("TextLabel")
keysTitle.Size = UDim2.new(1, -16, 0, 18)
keysTitle.Position = UDim2.new(0, 10, 0, 8)
keysTitle.BackgroundTransparency = 1
keysTitle.Text = "Active Keybinds          0"
keysTitle.TextColor3 = accentSoft
keysTitle.TextSize = 12
keysTitle.Font = Enum.Font.Gotham
keysTitle.TextXAlignment = Enum.TextXAlignment.Left
keysTitle.Parent = keys

local keysEmpty = Instance.new("TextLabel")
keysEmpty.Size = UDim2.new(1, -16, 0, 16)
keysEmpty.Position = UDim2.new(0, 10, 0, 28)
keysEmpty.BackgroundTransparency = 1
keysEmpty.Text = "No active binds"
keysEmpty.TextColor3 = Color3.fromRGB(80, 80, 80)
keysEmpty.TextSize = 11
keysEmpty.Font = Enum.Font.Gotham
keysEmpty.TextXAlignment = Enum.TextXAlignment.Left
keysEmpty.Parent = keys

-- Version
local ver = Instance.new("TextLabel")
ver.Size = UDim2.new(0, 160, 0, 16)
ver.Position = UDim2.new(1, -180, 1, -30)
ver.BackgroundTransparency = 1
ver.Text = "Infinite Yield FE v5.9.3"
ver.TextColor3 = Color3.fromRGB(50, 50, 50)
ver.TextSize = 11
ver.Font = Enum.Font.Gotham
ver.Parent = main

-- Toggle Panel
local panelVisible = true
floatBtn.MouseButton1Click:Connect(function()
	panelVisible = not panelVisible
	panel.Visible = panelVisible
end)

-------------------------------------------------
-- Loading Animation
-------------------------------------------------
task.spawn(function()
	local p = 0
	while p < 100 do
		p = math.min(p + math.random(3, 8), 100)
		barFill.Size = UDim2.new(p/100, 0, 1, 0)
		percent.Text = math.floor(p) .. "%"
		if p >= 85 then
			status.Text = "Ready!"
		end
		task.wait(0.12)
	end
	task.wait(0.5)
	TweenService:Create(loading, TweenInfo.new(0.6), {BackgroundTransparency = 1}):Play()
	for _, child in ipairs(loading:GetDescendants()) do
		if child:IsA("TextLabel") or child:IsA("Frame") then
			pcall(function()
				TweenService:Create(child, TweenInfo.new(0.5), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
			end)
		end
	end
	task.wait(0.7)
	loading.Visible = false
	main.Visible = true
end)

print("Moondiety UI loaded (Visual Only)")
