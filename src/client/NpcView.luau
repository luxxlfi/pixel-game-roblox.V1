--!strict
-- Menggambar NPC di part bertag "Npc". Gambarnya dari atribut Gambar.
local CollectionService = game:GetService("CollectionService")

local NpcArt = require(script.Parent.NpcArt)
local PixelArt = require(script.Parent.PixelArt)
local SpriteCard = require(script.Parent.SpriteCard)

local HEIGHT = 4 -- tinggi NPC, dalam stud
local ZOOM = 8 -- piksel kanvas per piksel gambar

local NpcView = {}
local cards: { [Instance]: { Part } } = {}

local function add(part: Instance)
	local art = NpcArt[part:GetAttribute("Gambar") :: string]
	if not part:IsA("BasePart") or not art or cards[part] or not part:IsDescendantOf(workspace) then
		return
	end
	local size = Vector2.new(art.width, art.height)
	local card, frame = SpriteCard.new("Npc", HEIGHT * art.width / art.height, HEIGHT, size * ZOOM)
	SpriteCard.image(frame).ImageContent = PixelArt.draw(art.art, art.colors, art.width, art.height)
	local feet = part.Position - Vector3.new(0, part.Size.Y / 2, 0)
	card.CFrame = CFrame.new(feet)
	card.Parent = workspace
	local shadow = SpriteCard.shadow("BayanganNpc")
	shadow.CFrame = CFrame.new(feet + SpriteCard.SHADOW_OFFSET)
	shadow.Parent = workspace
	cards[part] = { card, shadow }
end

function NpcView.start()
	CollectionService:GetInstanceAddedSignal("Npc"):Connect(add)
	CollectionService:GetInstanceRemovedSignal("Npc"):Connect(function(part)
		for _, item in cards[part] or {} do
			item:Destroy()
		end
		cards[part] = nil
	end)
	for _, part in CollectionService:GetTagged("Npc") do
		add(part)
	end
end

return NpcView
