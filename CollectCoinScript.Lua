-- Regular Coin Script (ServerScript inside coin)
local coin = script.Parent
local respawnTime = 5
local scoreAmount = 1
local debounce = false

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local gameOverFlag = ReplicatedStorage:WaitForChild("GameOver")

local function onTouch(otherPart)
	-- Stop if game is over or debounce active
	if debounce or gameOverFlag.Value == true then return end

	local player = game.Players:GetPlayerFromCharacter(otherPart.Parent)
	if player and player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins") then
		debounce = true

		-- Double-check gameOver again before awarding
		if not gameOverFlag.Value then
			player.leaderstats.Coins.Value += scoreAmount
		end

		-- Hide + respawn coin
		coin.Transparency = 1
		coin.CanCollide = false
		task.wait(respawnTime)
		coin.Transparency = 0
		coin.CanCollide = true

		debounce = false
	end
end

coin.Touched:Connect(onTouch)