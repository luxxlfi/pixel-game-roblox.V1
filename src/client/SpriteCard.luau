--!strict
-- Kartu tegak di dunia untuk gambar 2D yang dibuat saat main: pemain, tanaman, dan alat yang diayun.
-- Titik tengah kartunya ada di tanah, supaya urutan gambarnya benar terhadap pohon (lihat StandingCards).
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config).Camera

local STRETCH = 1 / math.cos(math.rad(Config.Pitch)) -- kartu tegak terlihat lebih pendek dari kamera miring

local BLOB = "rbxassetid://140533525703085"

local SpriteCard = {
	-- Bayangan sedikit di belakang kartu supaya selalu digambar lebih dulu.
	SHADOW_OFFSET = Vector3.new(0, 0.06, -0.1),
}

-- Part tak terlihat yang hanya menjadi tempat gambar.
function SpriteCard.holder(name: string, size: Vector3): Part
	local part = Instance.new("Part")
	part.Name = name
	part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch, part.CastShadow = true, false, false, false, false
	part.Transparency = 1
	part.Size = size
	return part
end

-- Mengembalikan kartu dan bingkai gambarnya. Tepi bawah bingkai pas di tanah kalau kartu diletakkan di tanah.
function SpriteCard.new(name: string, width: number, height: number, pixels: Vector2): (Part, Frame)
	local card = SpriteCard.holder(name, Vector3.new(width, height * STRETCH * 2, 0.05))
	local gui = Instance.new("SurfaceGui")
	gui.Name = "Sprite"
	gui.Face = Enum.NormalId.Back -- sisi yang menghadap kamera
	gui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	gui.CanvasSize = pixels * Vector2.new(1, 2)
	gui.LightInfluence = 0.3
	gui.Brightness = 0.45
	gui.ResetOnSpawn = false
	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.Size = UDim2.fromScale(1, 0.5)
	frame.Parent = gui
	gui.Parent = card
	return card, frame
end

function SpriteCard.shadow(name: string): Part
	local part = SpriteCard.holder(name, Vector3.new(2.2, 0.05, 1.2))
	local blob = Instance.new("Decal")
	blob.Face = Enum.NormalId.Top
	blob.Texture = BLOB
	blob.Color3 = Color3.new()
	blob.Transparency = 0.5
	blob.Parent = part
	return part
end

function SpriteCard.image(parent: Instance): ImageLabel
	local label = Instance.new("ImageLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromScale(1, 1)
	label.ResampleMode = Enum.ResamplerMode.Pixelated
	label.Parent = parent
	return label
end

return SpriteCard
