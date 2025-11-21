local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.ResetOnSpawn = false

-- Main Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 350, 0, 180)
frame.Position = UDim2.new(0.5, -175, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local padding = Instance.new("UIPadding", frame)
padding.PaddingTop = UDim.new(0, 15)
padding.PaddingLeft = UDim.new(0, 15)
padding.PaddingRight = UDim.new(0, 15)

-- DRAGGING SYSTEM (correct click+drag)
local UIS = game:GetService("UserInputService")
local dragging = false
local dragStart
local startPos

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
	end
end)

frame.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		frame.Position = UDim2.new( startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y )
	end
end)

-- Top Bar
local top = Instance.new("TextLabel", frame)
top.Text = "DrizzyOnTop"
top.Size = UDim2.new(1, -40, 0, 30)
top.BackgroundTransparency = 1
top.TextColor3 = Color3.fromRGB(200, 200, 200)
top.TextSize = 22
top.Font = Enum.Font.GothamBold
top.TextXAlignment = Enum.TextXAlignment.Left

-- Minimize Button
local min = Instance.new("TextButton", frame)
min.Text = "-"
min.Size = UDim2.new(0, 30, 0, 30)
min.Position = UDim2.new(1, -35, 0, 0)
min.BackgroundTransparency = 1
min.TextSize = 24
min.Font = Enum.Font.GothamBold
min.TextColor3 = Color3.new(1,1,1)

local minimized = false
local fullHeight = 180

min.MouseButton1Click:Connect(function()
	if minimized then
		frame:TweenSize(UDim2.new(0,350,0,fullHeight),"Out","Quad",0.25,true)
		min.Text = "-"
	else
		frame:TweenSize(UDim2.new(0,350,0,35),"Out","Quad",0.25,true)
		min.Text = "+"
	end
	minimized = not minimized
end)

-- Subtitle
local sub = Instance.new("TextLabel", frame)
sub.Text = "Made by DrizzyOnTop"
sub.Size = UDim2.new(1,0,0,20)
sub.Position = UDim2.new(0,0,0,35)
sub.BackgroundTransparency = 1
sub.TextColor3 = Color3.fromRGB(130,130,130)
sub.Font = Enum.Font.Gotham
sub.TextSize = 14
sub.TextXAlignment = Enum.TextXAlignment.Left

-- Button
local btn = Instance.new("TextButton", frame)
btn.Text = "DUPE 50M+ BRAINROTS"
btn.Size = UDim2.new(1,0,0,45)
btn.Position = UDim2.new(0,0,0,65)
btn.BackgroundColor3 = Color3.fromRGB(55,0,85)
btn.TextColor3 = Color3.fromRGB(230,230,230)
btn.TextSize = 18
btn.Font = Enum.Font.GothamBold
Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)

-- Note
local note = Instance.new("TextLabel", frame)
note.Text = "NOTE: Only works with brainrots 20m/s+"
note.Size = UDim2.new(1,0,0,20)
note.Position = UDim2.new(0,0,0,115)
note.BackgroundTransparency = 1
note.TextColor3 = Color3.fromRGB(140,120,140)
note.TextSize = 13
note.Font = Enum.Font.Gotham
note.TextXAlignment = Enum.TextXAlignment.Left
