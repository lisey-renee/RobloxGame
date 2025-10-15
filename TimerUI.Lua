-- TimerUI Script (StarterPlayerScripts)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

-- Wait for PlayerGui to exist
local playerGui = player:WaitForChild("PlayerGui")

-- Remove any existing TimerGUI to prevent overlaps
for _, gui in ipairs(playerGui:GetChildren()) do
	if gui.Name == "TimerGUI" then
		gui:Destroy()
	end
end

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TimerGUI"
screenGui.Parent = playerGui

-- Create and style customized TextLabel
local timerLabel = Instance.new("TextLabel")
timerLabel.Parent = screenGui
timerLabel.Size = UDim2.new(0, 250, 0, 60)
timerLabel.Position = UDim2.new(0.5, -125, 0, 20)
timerLabel.AnchorPoint = Vector2.new(0.5, 0)
timerLabel.BackgroundTransparency = 1
timerLabel.TextScaled = true
timerLabel.Font = Enum.Font.GothamBold
timerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)  -- white
timerLabel.TextStrokeTransparency = 0
timerLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
timerLabel.Text = "Time: 30"

-- Ensure GameOver BoolValue exists
local gameOverFlag = ReplicatedStorage:FindFirstChild("GameOver")
if not gameOverFlag then
	gameOverFlag = Instance.new("BoolValue")
	gameOverFlag.Name = "GameOver"
	gameOverFlag.Value = false
	gameOverFlag.Parent = ReplicatedStorage
end

-- Countdown
local timeLeft = 30
while timeLeft > 0 and not gameOverFlag.Value do
	timerLabel.Text = "Time: " .. timeLeft

	-- Turn red if less than 10 seconds
	if timeLeft <= 10 then
		timerLabel.TextColor3 = Color3.fromRGB(255, 0, 0)  -- red
	else
		timerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)  -- white
	end

	task.wait(1)
	timeLeft -= 1
end

-- When time runs out
timerLabel.Text = "GAME OVER!"
gameOverFlag.Value = true