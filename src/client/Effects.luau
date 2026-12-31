--!strict
-- Gerakan dan percikan kecil supaya kerja di lahan terasa. Hanya hiasan, tidak memengaruhi permainan.
local TweenService = game:GetService("TweenService")

local PixelArt = require(script.Parent.PixelArt)
local SpriteCard = require(script.Parent.SpriteCard)

local STUD = 20 -- piksel kanvas per stud
local VIEW = 5 -- lebar kartu ayunan, dalam stud
local ICON = 1.6
local HAND = 1.5 -- tinggi tangan dari tanah
local SWING = 0.22

local Effects = {}

-- Mengayun cangkul atau memiringkan penyiram di sisi yang dihadapi pemain.
function Effects.swing(itemId: string, feet: Vector3, facing: Vector3)
	local left = facing.X < 0
	local card, frame = SpriteCard.new("Ayunan", VIEW, VIEW, Vector2.new(VIEW, VIEW) * STUD)
	-- Bingkai ini berputar di titik tengahnya, jadi titik tengahnya adalah tangan pemain.
	local pivot = Instance.new("Frame")
	pivot.BackgroundTransparency = 1
	pivot.AnchorPoint = Vector2.new(0.5, 0.5)
	pivot.Size = UDim2.fromOffset(ICON * 2 * STUD, ICON * 2 * STUD)
	pivot.Position = UDim2.new(0.5, facing.X * 0.5 * STUD, 1, -HAND * STUD)
	pivot.Parent = frame

	local icon = SpriteCard.image(pivot)
	icon.ImageContent = PixelArt.get(itemId)
	icon.Size = UDim2.fromScale(0.5, 0.5)
	if not left then
		icon.ImageRectOffset = Vector2.new(PixelArt.SIZE, 0)
		icon.ImageRectSize = Vector2.new(-PixelArt.SIZE, PixelArt.SIZE)
	end
	local turn = if left then -1 else 1
	local angle = 115
	if itemId == "Penyiram" then
		icon.Position = UDim2.fromScale(if left then 0 else 0.5, 0.25)
		angle = 40
	else
		icon.Position = UDim2.fromScale(if left then 0.5 else 0, 0)
	end
	card.CFrame = CFrame.new(feet + Vector3.new(0, 0, if facing.Z < 0 then -0.08 else 0.08))
	card.Parent = workspace
	TweenService:Create(pivot, TweenInfo.new(SWING, Enum.EasingStyle.Back), { Rotation = angle * turn }):Play()
	task.delay(SWING + 0.12, card.Destroy, card)
end

-- Butiran kecil yang melompat lalu jatuh.
function Effects.burst(position: Vector3, color: Color3)
	for _ = 1, 8 do
		local size = math.random(12, 24) / 100
		local bit = SpriteCard.holder("Butiran", Vector3.new(size, size, size))
		bit.Transparency = 0
		bit.Anchored = false
		bit.Material = Enum.Material.SmoothPlastic
		bit.Color = color
		bit.Position = position + Vector3.new(math.random(-10, 10) / 10, 0.3, math.random(-10, 10) / 10)
		bit.Parent = workspace
		bit.AssemblyLinearVelocity = Vector3.new(math.random(-6, 6), math.random(16, 30), math.random(-6, 6))
		task.delay(0.35, bit.Destroy, bit)
	end
end

-- Hasil panen melayang naik dari petaknya.
function Effects.rise(itemId: string, ground: Vector3)
	local card, frame = SpriteCard.new("HasilPanen", ICON, 4, Vector2.new(ICON, 4) * STUD)
	local icon = SpriteCard.image(frame)
	icon.ImageContent = PixelArt.get(itemId)
	icon.Size = UDim2.fromOffset(ICON * STUD, ICON * STUD)
	icon.Position = UDim2.new(0, 0, 1, -ICON * STUD)
	card.CFrame = CFrame.new(ground + Vector3.new(0, 0, 0.9))
	card.Parent = workspace
	local info = TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService:Create(icon, info, { Position = UDim2.new() }):Play()
	task.delay(0.7, card.Destroy, card)
end

return Effects
