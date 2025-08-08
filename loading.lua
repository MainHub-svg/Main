-- Roblox Loading Screen - 0.8s tick, 3 min stuck at last part
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Dark gray background
local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, 0, 1, 0)
frame.Position = UDim2.new(0, 0, 0, 0)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.BorderSizePixel = 0
frame.Parent = screenGui

-- Main title label
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 100)
title.Position = UDim2.new(0, 0, 0.35, 0)
title.BackgroundTransparency = 1
title.Text = "xMainHubx Script"
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 45
title.Parent = frame

-- Countdown label
local countdownLabel = Instance.new("TextLabel")
countdownLabel.Size = UDim2.new(1, 0, 0, 60)
countdownLabel.Position = UDim2.new(0, 0, 0.6, 0)
countdownLabel.BackgroundTransparency = 1
countdownLabel.Text = ""
countdownLabel.Font = Enum.Font.GothamBold
countdownLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
countdownLabel.TextSize = 35
countdownLabel.Parent = frame

-- Animation control
local currentTitle = "xMainHubx Script"
local running = true

-- Dot animation loop
spawn(function()
	while running do
		for i = 0, 3 do
			title.Text = currentTitle .. string.rep(".", i)
			wait(0.5)
		end
	end
end)

-- Countdown logic with 0.8s per step
local cooldown = 15
for i = cooldown, 1, -1 do
	countdownLabel.Text = tostring(i)
	wait(0.8) -- faster ticking
end

-- After countdown ends
countdownLabel:Destroy()
currentTitle = "Enabling Script"

-- Stay stuck for 3 minutes
wait(180) -- 180 seconds = 3 minutes

-- Stop animation & remove UI
running = false
screenGui:Destroy()
