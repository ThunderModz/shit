local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then return end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local isMobile = UserInputService.TouchEnabled
	and not UserInputService.MouseEnabled

-- Remove old GUI
local oldGui = PlayerGui:FindFirstChild("ThunderModzHub")
if oldGui then
	oldGui:Destroy()
end

-- Screen GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ThunderModzHub"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = false
screenGui.DisplayOrder = 999
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Enabled = true
screenGui.Parent = PlayerGui

-- Main frame
local width = isMobile and 300 or 340
local height = isMobile and 390 or 430

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.fromOffset(width, height)
mainFrame.Position = UDim2.new(0.5, -width / 2, 0.5, -height / 2)
mainFrame.BackgroundColor3 = Color3.fromRGB(5, 15, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = true
mainFrame.Parent = screenGui

Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 16)

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(40, 140, 255)
mainStroke.Thickness = 1.5
mainStroke.Parent = mainFrame

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(5, 25, 55)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 10, 25))
})
gradient.Rotation = 135
gradient.Parent = mainFrame

-- Header
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 55)
topBar.BackgroundTransparency = 1
topBar.Active = true
topBar.Parent = mainFrame

local logo = Instance.new("TextLabel")
logo.Size = UDim2.fromOffset(36, 36)
logo.Position = UDim2.fromOffset(12, 9)
logo.BackgroundColor3 = Color3.fromRGB(20, 100, 210)
logo.Text = "T"
logo.TextColor3 = Color3.new(1, 1, 1)
logo.TextSize = 23
logo.Font = Enum.Font.GothamBold
logo.Parent = topBar
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 8)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -105, 0, 23)
title.Position = UDim2.fromOffset(57, 7)
title.BackgroundTransparency = 1
title.Text = "THUNDERMODZ"
title.TextColor3 = Color3.fromRGB(150, 210, 255)
title.TextSize = isMobile and 14 or 16
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topBar

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -105, 0, 17)
subtitle.Position = UDim2.fromOffset(57, 29)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Trade Controller"
subtitle.TextColor3 = Color3.fromRGB(100, 160, 210)
subtitle.TextSize = 11
subtitle.Font = Enum.Font.Gotham
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = topBar

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.fromOffset(30, 30)
minimizeBtn.Position = UDim2.new(1, -40, 0, 12)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(15, 50, 90)
minimizeBtn.Text = "âˆ’"
minimizeBtn.TextColor3 = Color3.new(1, 1, 1)
minimizeBtn.TextSize = 20
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = topBar
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 7)

-- Divider
local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -24, 0, 1)
divider.Position = UDim2.new(0, 12, 0, 55)
divider.BackgroundColor3 = Color3.fromRGB(40, 120, 220)
divider.BorderSizePixel = 0
divider.Parent = mainFrame

-- Content
local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, -24, 1, -75)
content.Position = UDim2.fromOffset(12, 65)
content.BackgroundTransparency = 1
content.Parent = mainFrame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 9)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = content

-- Button creator
local function createToggleButton(name, icon, order)
	local container = Instance.new("Frame")
	container.Name = "Button_" .. order
	container.Size = UDim2.new(1, 0, 0, 52)
	container.BackgroundColor3 = Color3.fromRGB(10, 30, 55)
	container.BorderSizePixel = 0
	container.LayoutOrder = order
	container.Parent = content

	Instance.new("UICorner", container).CornerRadius = UDim.new(0, 10)

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(30, 100, 180)
	stroke.Transparency = 0.4
	stroke.Parent = container

	local iconLabel = Instance.new("TextLabel")
	iconLabel.Size = UDim2.fromOffset(32, 32)
	iconLabel.Position = UDim2.new(0, 10, 0.5, -16)
	iconLabel.BackgroundColor3 = Color3.fromRGB(20, 80, 150)
	iconLabel.Text = icon
	iconLabel.TextColor3 = Color3.fromRGB(170, 220, 255)
	iconLabel.TextSize = 19
	iconLabel.Font = Enum.Font.GothamBold
	iconLabel.Parent = container
	Instance.new("UICorner", iconLabel).CornerRadius = UDim.new(0, 7)

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(1, -110, 1, 0)
	nameLabel.Position = UDim2.fromOffset(52, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = name
	nameLabel.TextColor3 = Color3.fromRGB(210, 230, 255)
	nameLabel.TextSize = isMobile and 11 or 13
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextXAlignment = Enum.TextXAlignment.Left
	nameLabel.TextWrapped = true
	nameLabel.Parent = container

	local track = Instance.new("Frame")
	track.Size = UDim2.fromOffset(42, 23)
	track.Position = UDim2.new(1, -52, 0.5, -11)
	track.BackgroundColor3 = Color3.fromRGB(15, 35, 60)
	track.Parent = container
	Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.fromOffset(17, 17)
	knob.Position = UDim2.new(0, 3, 0.5, -8)
	knob.BackgroundColor3 = Color3.fromRGB(130, 180, 220)
	knob.Parent = track
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	local clickButton = Instance.new("TextButton")
	clickButton.Size = UDim2.fromScale(1, 1)
	clickButton.BackgroundTransparency = 1
	clickButton.Text = ""
	clickButton.Parent = container

	local enabled = false

	clickButton.Activated:Connect(function()
		enabled = not enabled

		TweenService:Create(knob, TweenInfo.new(0.2), {
			Position = enabled
				and UDim2.new(1, -20, 0.5, -8)
				or UDim2.new(0, 3, 0.5, -8),
			BackgroundColor3 = enabled
				and Color3.fromRGB(200, 235, 255)
				or Color3.fromRGB(130, 180, 220)
		}):Play()

		TweenService:Create(track, TweenInfo.new(0.2), {
			BackgroundColor3 = enabled
				and Color3.fromRGB(20, 110, 220)
				or Color3.fromRGB(15, 35, 60)
		}):Play()

		stroke.Color = enabled
			and Color3.fromRGB(50, 160, 255)
			or Color3.fromRGB(30, 100, 180)

		print("[ThunderModz] " .. name .. ": "
			.. (enabled and "ON" or "OFF"))
	end)
end

-- Four buttons
createToggleButton("Freeze Trade", "â„", 1)
createToggleButton("Auto Accept", "âœ“", 2)
createToggleButton("Cancel Trade", "âœ•", 3)
createToggleButton("GIVE ALL BEST ITEM", "â˜…", 4)

-- Footer
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 18)
footer.Position = UDim2.new(0, 0, 1, -20)
footer.BackgroundTransparency = 1
footer.Text = "Made By ThunderModz"
footer.TextColor3 = Color3.fromRGB(100, 180, 240)
footer.TextSize = 10
footer.Font = Enum.Font.GothamBold
footer.Parent = mainFrame

-- Minimize
local minimized = false
local fullSize = UDim2.fromOffset(width, height)
local miniSize = UDim2.fromOffset(width, 55)

minimizeBtn.Activated:Connect(function()
	minimized = not minimized
	content.Visible = not minimized
	divider.Visible = not minimized
	footer.Visible = not minimized
	minimizeBtn.Text = minimized and "+" or "âˆ’"

	TweenService:Create(mainFrame, TweenInfo.new(0.2), {
		Size = minimized and miniSize or fullSize
	}):Play()
end)

-- Drag with mouse or touch
local dragging = false
local dragInput
local dragStart
local startPosition

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPosition = mainFrame.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

topBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input == dragInput then
		local delta = input.Position - dragStart

		mainFrame.Position = UDim2.new(
			startPosition.X.Scale,
			startPosition.X.Offset + delta.X,
			startPosition.Y.Scale,
			startPosition.Y.Offset + delta.Y
		)
	end
end)

-- Border animation
local connection
connection = RunService.Heartbeat:Connect(function()
	if not screenGui.Parent then
		connection:Disconnect()
		return
	end

	mainStroke.Transparency =
		0.25 + ((math.sin(os.clock() * 1.5) + 1) / 2) * 0.35
end)

print("[ThunderModz] GUI loaded")-- Notice popup
local popup = Instance.new("Frame")
popup.Name = "NoticePopup"
popup.AnchorPoint = Vector2.new(0.5, 0.5)
popup.Position = UDim2.fromScale(0.5, 0.5)
popup.Size = UDim2.fromOffset(260, 140)
popup.BackgroundColor3 = Color3.fromRGB(8, 22, 45)
popup.BorderSizePixel = 0
popup.Active = true
popup.ZIndex = 10
popup.Parent = screenGui
Instance.new("UICorner", popup).CornerRadius = UDim.new(0, 12)

local popupStroke = Instance.new("UIStroke")
popupStroke.Color = Color3.fromRGB(40, 140, 255)
popupStroke.Thickness = 1.5
popupStroke.Parent = popup

local message = Instance.new("TextLabel")
message.Size = UDim2.new(1, -24, 0, 70)
message.Position = UDim2.fromOffset(12, 10)
message.BackgroundTransparency = 1
message.Text = "Wait for 10 seconds for the lag to remove"
message.TextColor3 = Color3.fromRGB(210, 230, 255)
message.TextSize = 15
message.TextWrapped = true
message.Font = Enum.Font.GothamBold
message.Parent = popup

local okButton = Instance.new("TextButton")
okButton.Size = UDim2.fromOffset(100, 34)
okButton.Position = UDim2.new(0.5, -50, 1, -46)
okButton.BackgroundColor3 = Color3.fromRGB(20, 110, 220)
okButton.Text = "Okay"
okButton.TextColor3 = Color3.new(1, 1, 1)
okButton.TextSize = 15
okButton.Font = Enum.Font.GothamBold
okButton.Parent = popup
Instance.new("UICorner", okButton).CornerRadius = UDim.new(0, 8)

okButton.Activated:Connect(function()
	popup:Destroy()
end)
