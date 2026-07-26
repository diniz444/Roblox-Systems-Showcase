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
end



return DataManager
