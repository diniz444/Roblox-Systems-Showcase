local RNGService = {}

local HttpService = game:GetService("HttpService")

local MAX_CHARACTERS_PER_ZONE = 24
local CharactersOnWorld = {}

local function GenerateID()
	return HttpService:GenerateGUID(false)
end

RNGService.Zones = {
	Forest = {
		{
			Name = "Slime",
			Rarity = "Common",
			Weight = 700,
			Health = 30,
			Income = 1,
		},

		{
			Name = "Knight",
			Rarity = "Rare",
			Weight = 200,
			Health = 150,
			Income = 5,
		},

		{
			Name = "Dragon",
			Rarity = "Legendary",
			Weight = 25,
			Health = 2500,
			Income = 25,
		},
	},

	Desert = {
		{
			Name = "Bandit",
			Rarity = "Common",
			Weight = 600,
			Health = 40,
			Income = 2,
		},

		{
			Name = "Guardian",
			Rarity = "Epic",
			Weight = 80,
			Health = 700,
			Income = 15,
		},
	}
}

local function CountCharacters(zoneName)
	local total = 0

	for _, character in pairs(CharactersOnWorld) do
		if character.Zone == zoneName then
			total += 1
		end
	end

	return total
end

function RNGService.RemoveCharacter(id)
	CharactersOnWorld[id] = nil
end

function RNGService.Roll(zoneName)

	local zone = RNGService.Zones[zoneName]

	if not zone then
		return nil
	end

	if CountCharacters(zoneName) >= MAX_CHARACTERS_PER_ZONE then
		return nil
	end

	local totalWeight = 0

	for _, character in ipairs(zone) do
		totalWeight += character.Weight
	end

	local randomValue = math.random(totalWeight)
	local currentWeight = 0

	for _, character in ipairs(zone) do

		currentWeight += character.Weight

		if randomValue <= currentWeight then

			local generatedCharacter = {
				ID = GenerateID(),
				Name = character.Name,
				Rarity = character.Rarity,
				Health = character.Health,
				Income = character.Income,
				Zone = zoneName,
			}

			CharactersOnWorld[generatedCharacter.ID] = generatedCharacter

			return generatedCharacter
		end
	end

	return nil
end

function RNGService.GetCharactersOnWorld()
	return CharactersOnWorld
end

return RNGService