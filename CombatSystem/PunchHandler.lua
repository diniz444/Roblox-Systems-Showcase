local Players = game:GetService("Players")

local PunchEvent = game.ReplicatedStorage.Remotes.Events.PunchEvent
local DealDamage = game.ServerStorage.Bindables.Event.DealDamage

local COOLDOWN = 0.5
local activeCooldowns = {}

local function createHitbox(character)
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then
		return nil
	end

	local hitbox = Instance.new("Part")
	hitbox.Name = "PunchHitbox"
	hitbox.Size = Vector3.new(5,5,5)
	hitbox.Transparency = 1
	hitbox.CanCollide = false
	hitbox.Massless = true
	hitbox.CFrame = root.CFrame * CFrame.new(0,0,-4)
	hitbox.Parent = workspace

	local weld = Instance.new("WeldConstraint")
	weld.Part0 = root
	weld.Part1 = hitbox
	weld.Parent = hitbox

	return hitbox
end

local function attack(player, damage)
	local character = player.Character
	if not character then
		return
	end

	local hitbox = createHitbox(character)
	if not hitbox then
		return
	end

	local hitTargets = {}

	local connection
	connection = hitbox.Touched:Connect(function(part)

		local model = part.Parent
		if not model then
			return
		end

		if hitTargets[model] then
			return
		end

		if not model:GetAttribute("Character") then
			return
		end

		hitTargets[model] = true

		DealDamage:Fire(model, damage, player)
	end)

	task.delay(0.1,function()
		connection:Disconnect()
		hitbox:Destroy()
	end)
end

PunchEvent.OnServerEvent:Connect(function(player, damage)

	if activeCooldowns[player] then
		return
	end

	activeCooldowns[player] = true

	attack(player, damage)

	task.delay(COOLDOWN,function()
		activeCooldowns[player] = nil
	end)
end)

Players.PlayerRemoving:Connect(function(player)
	activeCooldowns[player] = nil
end)