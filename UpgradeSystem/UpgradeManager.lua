local UpgradeManager = {}

local UpgradeConfig = require(script.Parent.UpgradeConfig)

function UpgradeManager:GetUpgradeValue(player, upgradeType, currentValue)
	
	local config = UpgradeConfig[upgradeType]
	if not config then return 0 end
	
	return currentValue + (config.Increment * player.Data.Upgrades[upgradeType])
end


function UpgradeManager:GetUpgradeInfo(player)

	local upgrades = player.Data.Upgrades

	return {
		Levels = {
			Strength = upgrades.Strength,
			Speed = upgrades.Speed,
			Backpack = upgrades.Backpack
		},

		NextLevel = {
			Strength = upgrades.Strength + 1,
			Speed = upgrades.Speed + 1,
			Backpack = upgrades.Backpack + 1
		},

		MaxLevels = {
			Strength = UpgradeConfig.Strength.MaxLevel,
			Speed = UpgradeConfig.Speed.MaxLevel,
			Backpack = UpgradeConfig.Backpack.MaxLevel
		}
	}
end


function UpgradeManager:CanUpgrade(player, upgradeType)

	local config = UpgradeConfig[upgradeType]

	if not config then
		return false
	end

	return player.Data.Upgrades[upgradeType] < config.MaxLevel
end


function UpgradeManager:ApplyUpgrade(player, upgradeType)

	if not self:CanUpgrade(player, upgradeType) then
		return false
	end

	player.Data.Upgrades[upgradeType] += 1

	return true
end


return UpgradeManager