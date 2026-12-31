--!strict
-- Kamera tetap satu arah, miring ke bawah, dan mengikuti pemain.
-- Di dalam part bertag "RuangKamera", kamera memakai jarak dari atribut JarakKamera dan tidak keluar dari ruangannya.
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config).Camera

local FollowCamera = {}

local function roomAt(position: Vector3): BasePart?
	for _, room in CollectionService:GetTagged("RuangKamera") do
		if room:IsA("BasePart") then
			local offset = position - room.Position
			if math.abs(offset.X) < room.Size.X / 2 and math.abs(offset.Y) < room.Size.Y / 2 and math.abs(offset.Z) < room.Size.Z / 2 then
				return room
			end
		end
	end
	return nil
end

-- Ruangan yang muat di layar ditampilkan diam di tengah. Yang lebih besar digeser sampai tepinya saja.
local function clampTo(value: number, center: number, size: number, view: number): number
	local slack = math.max(0, (size - view) / 2)
	return math.clamp(value, center - slack, center + slack)
end

function FollowCamera.start()
	local pitch = math.rad(Config.Pitch)
	local look = CFrame.Angles(-pitch, 0, 0).LookVector
	local focus: Vector3? = nil
	local distance = Config.Distance
	RunService:BindToRenderStep("FollowCamera", Enum.RenderPriority.Camera.Value + 1, function(dt: number)
		local camera = workspace.CurrentCamera
		local character = Players.LocalPlayer.Character
		local root = character and character:FindFirstChild("HumanoidRootPart") :: BasePart?
		if root and camera then
			local position = root.Position
			local target = Vector3.new(position.X, Config.LookHeight, position.Z)
			local room = roomAt(position)
			distance = Config.Distance
			if room then
				distance = (room:GetAttribute("JarakKamera") :: number?) or Config.Distance
				local high = 2 * distance * math.tan(math.rad(Config.FieldOfView) / 2)
				local wide = high * camera.ViewportSize.X / camera.ViewportSize.Y
				target = Vector3.new(
					clampTo(position.X, room.Position.X, room.Size.X, wide),
					room.Position.Y,
					clampTo(position.Z, room.Position.Z, room.Size.Z, high / math.sin(pitch))
				)
			end
			-- Langsung pindah kalau jauh (baru muncul atau lewat pintu), selain itu mengejar halus.
			if not focus or (target - focus).Magnitude > 40 then
				focus = target
			else
				focus = focus:Lerp(target, 1 - math.exp(-Config.Smoothing * dt))
			end
		end
		if focus and camera then
			camera.CameraType = Enum.CameraType.Scriptable
			camera.FieldOfView = Config.FieldOfView
			camera.CFrame = CFrame.lookAlong(focus - look * distance, look)
		end
	end)
end

return FollowCamera
