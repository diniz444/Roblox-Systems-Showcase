local UpgradeService = {}

local Remotes = game.ReplicatedStorage.Remotes.Functions

local UpgradeManager = require(script.Parent.UpgradeManager)


Remotes.GetUpgradesData.OnServerInvoke = function(player)

	return UpgradeManager:GetUpgradeInfo(player)

end


Remotes.Upgrade.OnServerInvoke = function(player, upgradeType)

	return UpgradeManager:ApplyUpgrade(player, upgradeType)

end


Remotes.IsPlayerOnMaxLevel.OnServerInvoke = function(player, upgradeType)

	return not UpgradeManager:CanUpgrade(player, upgradeType)

end


return UpgradeService