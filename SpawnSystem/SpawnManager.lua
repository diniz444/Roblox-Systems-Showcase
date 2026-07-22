local SpawnManager = {}

local MAX_CHARACTERS = 24

local activeCharacters = {}

local DESPAWN_TIMES = {
	Common = 45,
	Rare = 90,
	Epic = 180,
	Legendary = 300,
	Celestial = 600,
}

function SpawnManager:GetRandomSpawnPoint(area)
	local size = area.Size

	local x = math.random(-size.X / 2, size.X / 2)
	local z = math.random(-size.Z / 2, size.Z / 2)

	return area.Position + Vector3.new(x, 3, z)
end

function SpawnManager:CanSpawn(zone)
	local count = 0

	for _, character in pairs(activeCharacters) do
		if character.Zone == zone then
			count += 1
		end
	end

	return count < MAX_CHARACTERS
end

function SpawnManager:Register(characterData)
	activeCharacters[characterData.ID] = characterData
end

function SpawnManager:Remove(characterId)
	activeCharacters[characterId] = nil
end

function SpawnManager:GetDespawnTime(rarity)
	return DESPAWN_TIMES[rarity] or 60
end

return SpawnManager