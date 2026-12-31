--!strict
-- Benda tinggi yang menutupi pemain dibuat tembus pandang selama pemain ada di belakangnya.
-- Berlaku untuk semua Model bertag "Menutupi", baik gambar 2D (pohon) maupun benda 3D (lemari).
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config).Camera

local TAG = "Menutupi"
local FADED = 0.65
local LAYERS = 1.15 -- benda 3D terdiri dari beberapa lapis, jadi tiap lapisnya lebih tembus daripada gambar pohon
local SPEED = 8

type Cover = { decals: { Decal }, parts: { BasePart }, x: number, z: number, half: number, top: number, value: number }

local SLOPE = math.tan(math.rad(Config.Pitch))

local TreeFade = {}
local covers: { [Instance]: Cover } = {}

local function add(item: Instance)
	if not item:IsA("Model") then
		return
	end
	local decals, parts = {}, {}
	local low, high, back, top = math.huge, -math.huge, math.huge, 0
	for _, d in item:GetDescendants() do
		local part: BasePart? = nil
		if d:IsA("Decal") and d.Name ~= "Blob" then
			table.insert(decals, d)
			local card = d.Parent
			part = if card and card:IsA("BasePart") then card else nil
		elseif d:IsA("BasePart") and d.Transparency < 1 then
			table.insert(parts, d)
			part = d
		end
		if part then
			-- Ukuran sepanjang sumbu dunia, supaya benar juga untuk benda yang diputar.
			local cf, size = part.CFrame, part.Size
			local x = (math.abs(cf.RightVector.X) * size.X + math.abs(cf.UpVector.X) * size.Y + math.abs(cf.LookVector.X) * size.Z) / 2
			local y = (math.abs(cf.RightVector.Y) * size.X + math.abs(cf.UpVector.Y) * size.Y + math.abs(cf.LookVector.Y) * size.Z) / 2
			local z = (math.abs(cf.RightVector.Z) * size.X + math.abs(cf.UpVector.Z) * size.Y + math.abs(cf.LookVector.Z) * size.Z) / 2
			low, high = math.min(low, cf.X - x), math.max(high, cf.X + x)
			back, top = math.min(back, cf.Z - z), math.max(top, cf.Y + y)
		end
	end
	covers[item] = { decals = decals, parts = parts, x = (low + high) / 2, z = back, half = (high - low) / 2, top = top, value = 0 }
end

function TreeFade.start()
	CollectionService:GetInstanceAddedSignal(TAG):Connect(add)
	CollectionService:GetInstanceRemovedSignal(TAG):Connect(function(item)
		covers[item] = nil
	end)
	for _, item in CollectionService:GetTagged(TAG) do
		add(item)
	end
	RunService.Heartbeat:Connect(function(dt)
		local character = Players.LocalPlayer.Character
		local root = character and character:FindFirstChild("HumanoidRootPart") :: BasePart?
		if not root then
			return
		end
		local x, z = root.Position.X, root.Position.Z
		local ground = root.Position.Y - root.Size.Y
		for _, cover in covers do
			local ahead = cover.z - z
			-- Makin tinggi bendanya, makin jauh tanah di belakangnya yang tertutup dari kamera.
			local hides = ahead > 0 and ahead < (cover.top - ground) / SLOPE and math.abs(cover.x - x) < cover.half
			local goal = if hides then FADED else 0
			if cover.value ~= goal then
				local step = SPEED * FADED * dt
				cover.value = if goal > cover.value then math.min(goal, cover.value + step) else math.max(goal, cover.value - step)
				for _, decal in cover.decals do
					decal.Transparency = cover.value
				end
				for _, part in cover.parts do
					part.LocalTransparencyModifier = math.min(1, cover.value * LAYERS)
				end
			end
		end
	end)
end

return TreeFade
