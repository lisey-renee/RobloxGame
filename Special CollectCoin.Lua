-- Script inside the Coin
-- Special Coin Script
local coin = script.Parent
local respawnTime = 10
-- Gives player 5 extra points
local scoreAmount = 5
local debounce = false

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local gameOverFlag = ReplicatedStorage:WaitForChild("GameOver")

local function onTouch(otherPart)
	if debounce or gameOverFlag.Value == true then return end

	local player = game.Players:GetPlayerFromCharacter(otherPart.Parent)
	if player and player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins") then
		debounce = true

		-- Check again to be safe
		if not gameOverFlag.Value then
			player.leaderstats.Coins.Value += scoreAmount
		end

		-- Hide + respawn
		coin.Transparency = 1
		coin.CanCollide = false
		task.wait(respawnTime)
		coin.Transparency = 0
		coin.CanCollide = true

		debounce = false
	end
end

coin.Touched:Connect(onTouch)