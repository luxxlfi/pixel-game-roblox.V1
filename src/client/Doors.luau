--!strict
-- Saat pemain berjalan ke pintu, layar digelapkan, server memindahkan pemain, lalu layar dibuka lagi.
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local FADE = 0.25
local TIMEOUT = 3 -- kalau server tidak menjawab, layar tetap dibuka lagi

local Doors = {}

local function rootOf(): BasePart?
	local character = Players.LocalPlayer.Character
	return character and character:FindFirstChild("HumanoidRootPart") :: BasePart?
end

local function inside(door: BasePart, position: Vector3): boolean
	local offset = door.CFrame:PointToObjectSpace(position)
	local half = door.Size / 2
	return math.abs(offset.X) < half.X and math.abs(offset.Y) < half.Y and math.abs(offset.Z) < half.Z
end

local function touched(): BasePart?
	local root = rootOf()
	if root then
		for _, door in CollectionService:GetTagged("Pintu") do
			if door:IsA("BasePart") and inside(door, root.Position) then
				return door
			end
		end
	end
	return nil
end

local function curtain(): Frame
	local gui = Instance.new("ScreenGui")
	gui.Name = "LayarGelap"
	gui.DisplayOrder = 100
	gui.ScreenInsets = Enum.ScreenInsets.None
	gui.ResetOnSpawn = false
	local frame = Instance.new("Frame")
	frame.BackgroundColor3 = Color3.new()
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.Size = UDim2.fromScale(1, 1)
	frame.Parent = gui
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	return frame
end

function Doors.start()
	task.spawn(function()
		local event = ReplicatedStorage:WaitForChild("UseDoor") :: RemoteEvent
		local frame = curtain()
		local function fade(transparency: number)
			local tween = TweenService:Create(frame, TweenInfo.new(FADE), { BackgroundTransparency = transparency })
			tween:Play()
			tween.Completed:Wait()
		end
		while true do
			RunService.Heartbeat:Wait()
			local door = touched()
			if door then
				fade(0)
				event:FireServer(door)
				local from, started = door.Position, os.clock()
				repeat
					RunService.Heartbeat:Wait()
					local root = rootOf()
				until (root and (root.Position - from).Magnitude > 20) or os.clock() - started > TIMEOUT
				task.wait(0.1)
				fade(1)
				-- Pintu baru aktif lagi setelah pemain keluar dari areanya.
				while touched() do
					RunService.Heartbeat:Wait()
				end
			end
		end
	end)
end

return Doors
