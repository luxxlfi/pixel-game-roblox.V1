--!strict
-- Badan pemain di server: tidak bisa lompat, semua sama tinggi, dan tidak saling dorong.
-- Yang terlihat di layar adalah sprite dari client (CharacterSprites), bukan avatar.
local PhysicsService = game:GetService("PhysicsService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local GROUP = "Players"

local Characters = {}

local function setGroup(item: Instance)
	if item:IsA("BasePart") then
		item.CollisionGroup = GROUP
	end
end

local function prepare(character: Model)
	character.DescendantAdded:Connect(setGroup)
	for _, item in character:GetDescendants() do
		setGroup(item)
	end
	local humanoid = character:WaitForChild("Humanoid", 10) :: Humanoid?
	if not humanoid then
		return
	end
	humanoid.UseJumpPower = true
	humanoid.JumpPower = 0
	humanoid.WalkSpeed = Config.Character.WalkSpeed
	-- Avatar mengubah HipHeight lagi setelah bentuknya selesai dimuat, jadi dikembalikan setiap berubah.
	local function stand()
		if math.abs(humanoid.HipHeight - Config.Character.HipHeight) > 0.01 then
			humanoid.HipHeight = Config.Character.HipHeight
		end
	end
	humanoid:GetPropertyChangedSignal("HipHeight"):Connect(stand)
	stand()
end

function Characters.start()
	PhysicsService:RegisterCollisionGroup(GROUP)
	PhysicsService:CollisionGroupSetCollidable(GROUP, GROUP, false)
	local function track(player: Player)
		player.CharacterAdded:Connect(prepare)
		if player.Character then
			task.spawn(prepare, player.Character)
		end
	end
	Players.PlayerAdded:Connect(track)
	for _, player in Players:GetPlayers() do
		track(player)
	end
end

return Characters
