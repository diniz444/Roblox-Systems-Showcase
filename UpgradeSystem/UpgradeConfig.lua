local UpgradeConfig = {}

UpgradeConfig.Upgrades = {

	Strength = {
		BasePrice = 100,
		Increment = 25,
		MaxLevel = 35
	},

	Speed = {
		BasePrice = 100,
		Increment = 0.5,
		MaxLevel = 20
	},

	Backpack = {
		BasePrice = 100,
		Increment = 1,
		MaxLevel = 15
	}

}


function UpgradeConfig.GetPrice(upgradeType, level)

	local config = UpgradeConfig.Upgrades[upgradeType]

	if not config then
		return nil
	end

	if level >= config.MaxLevel then
		return nil
	end

	return math.floor(config.BasePrice * (1.25 ^ level))

end


return UpgradeConfig