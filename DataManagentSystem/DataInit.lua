-- Player data initialization system
-- Built with Luau + ProfileStore


local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")
local RunService = game:GetService("RunService")


local ProfileStore = require(
	ServerScriptService.ProfileStore.Libraries.ProfileStore
)

local Template = require(
	ServerScriptService.ProfileStore.DataScripts.Template
)

local DataManager = require(
	ServerScriptService.ProfileStore.DataScripts.DataManager
)



-- Uses different databases for testing and production
local function GetDataStoreName()
	if RunService:IsStudio() then
		return "Studio"
	end

	return "Live"
end



local PlayerData = ProfileStore.New(
	GetDataStoreName(),
	Template
)



local function InitializePlayer(player, profile)

	-- Example leaderstats
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player


	local level = Instance.new("IntValue")
	level.Name = "Level"
	level.Value = profile.Data.Level
	level.Parent = leaderstats


	local currency = Instance.new("IntValue")
	currency.Name = "Currency"
	currency.Value = profile.Data.Currency
	currency.Parent = leaderstats


end



local function PlayerAdded(player)

	local profile = PlayerData:StartSessionAsync(
		"Player_" .. player.UserId,
		{
			Cancel = function()
				return player.Parent ~= Players
			end,
		}
	)


	if not profile then
		player:Kick("Data loading error")
		return
	end



	-- GDPR compliance
	profile:AddUserId(player.UserId)


	-- Adds missing template values
	profile:Reconcile()



	-- Session safety
	profile.OnSessionEnd:Connect(function()

		DataManager.Profiles[player] = nil

		player:Kick(
			"Data session error. Please reconnect."
		)

	end)



	if player.Parent == Players then

		DataManager.Profiles[player] = profile

		InitializePlayer(
			player,
			profile
		)

	else

		profile:EndSession()

	end

end




-- Handles players that joined before the script started
for _, player in Players:GetPlayers() do
	task.spawn(
		PlayerAdded,
		player
	)
end



Players.PlayerAdded:Connect(PlayerAdded)



Players.PlayerRemoving:Connect(function(player)

	local profile = DataManager.Profiles[player]

	if not profile then
		return
	end


	profile:EndSession()

	DataManager.Profiles[player] = nil

end)