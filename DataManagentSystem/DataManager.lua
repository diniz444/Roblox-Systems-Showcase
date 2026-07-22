-- Generic player data management system
-- Built with Luau + ProfileStore

local DataManager = {}

DataManager.Profiles = {}


-- Returns the player's profile
function DataManager.GetProfile(player)
	return DataManager.Profiles[player]
end


-- Returns a data value
function DataManager.GetData(player, key)
	local profile = DataManager.Profiles[player]

	if not profile then
		return nil
	end

	return profile.Data[key]
end


-- Changes a data value
function DataManager.SetData(player, key, value)
	local profile = DataManager.Profiles[player]

	if not profile then
		return false
	end

	profile.Data[key] = value
	
	return true
end


-- Adds a number value
function DataManager.AddData(player, key, amount)
	local profile = DataManager.Profiles[player]

	if not profile then
		return false
	end

	profile.Data[key] += amount

	return true
end


-- Inventory

function DataManager.GetInventory(player)
	local profile = DataManager.Profiles[player]

	if not profile then
		return {}
	end

	return profile.Data.Inventory
end


function DataManager.AddItem(player, itemID, itemData)
	local profile = DataManager.Profiles[player]

	if not profile then
		return false
	end


	profile.Data.Inventory[itemID] = itemData

	return true
end


function DataManager.RemoveItem(player, itemID)
	local profile = DataManager.Profiles[player]

	if not profile then
		return false
	end


	if profile.Data.Inventory[itemID] then
		profile.Data.Inventory[itemID] = nil
		return true
	end

	return false
end



-- Currency System

function DataManager.AddCurrency(player, amount)
	local profile = DataManager.Profiles[player]

	if not profile then
		return false
	end


	profile.Data.Currency += amount

	return true
end


function DataManager.RemoveCurrency(player, amount)
	local profile = DataManager.Profiles[player]

	if not profile then
		return false
	end


	if profile.Data.Currency < amount then
		return false
	end


	profile.Data.Currency -= amount

	return true
end



-- Upgrade System

function DataManager.GetUpgradeLevel(player, upgradeName)
	local profile = DataManager.Profiles[player]

	if not profile then
		return 0
	end


	return profile.Data.Upgrades[upgradeName] or 0
end


function DataManager.Upgrade(player, upgradeName)
	local profile = DataManager.Profiles[player]

	if not profile then
		return false
	end


	if profile.Data.Upgrades[upgradeName] then
		profile.Data.Upgrades[upgradeName] += 1
		return true
	end


	return false
end



return DataManager