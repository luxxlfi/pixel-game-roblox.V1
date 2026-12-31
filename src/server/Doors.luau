--!strict
-- Memindahkan pemain lewat pintu di server yang sama, misalnya masuk dan keluar rumah.
-- Pintu adalah part bertag "Pintu" dengan atribut Tujuan. Tujuannya part bertag "TujuanPintu" dengan nama yang sama.
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local REACH = 8 -- pemain harus sedekat ini dengan pintunya, dalam stud

local Doors = {}

local function goalFor(door: Instance): BasePart?
	local name = door:GetAttribute("Tujuan")
	for _, goal in CollectionService:GetTagged("TujuanPintu") do
		if goal.Name == name and goal:IsA("BasePart") and goal:IsDescendantOf(workspace) then
			return goal
		end
	end
	warn("Tujuan pintu tidak ditemukan: " .. tostring(name))
	return nil
end

local function use(player: Player, door: any)
	if typeof(door) ~= "Instance" or not door:IsA("BasePart") or not door:HasTag("Pintu") then
		return
	end
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart") :: BasePart?
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not character or not root or not humanoid or (root.Position - door.Position).Magnitude > REACH then
		return
	end
	local goal = goalFor(door)
	if goal then
		local floor = goal.Position.Y - goal.Size.Y / 2
		character:PivotTo(CFrame.new(goal.Position.X, floor + root.Size.Y / 2 + humanoid.HipHeight, goal.Position.Z))
	end
end

function Doors.start()
	local event = Instance.new("RemoteEvent")
	event.Name = "UseDoor"
	event.OnServerEvent:Connect(use)
	event.Parent = ReplicatedStorage
end

return Doors
