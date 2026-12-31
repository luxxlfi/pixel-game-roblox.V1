--!strict
-- Menggambar semua pemain sebagai sprite. Sementara memakai petani dari demo 2.5D sampai karakter kita jadi.
-- Sprite berdiri tegak seperti pohon, bukan menghadap kamera, supaya kepalanya tidak masuk ke tembok di belakangnya.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local SpriteCard = require(script.Parent.SpriteCard)

-- Lembar gambar petani: baris FR (depan), BK (belakang), LS (kiri). Kanan adalah kiri yang dibalik.
local CELL = 128 -- ukuran satu gambar di lembar, dalam piksel
local STUDS = 6.4 -- ukuran satu gambar di dunia, dalam stud
local FOOT = 61 / 64 -- letak kaki dari atas gambar
local IDLE = { image = "rbxassetid://73891110787475", frames = 1, fps = 1 }
local WALK = { image = "rbxassetid://104063993995181", frames = 6, fps = 8 }
local ROW = { Front = 0, Back = 1, Left = 2, Right = 2 }
local DIRECTION: { [string]: Vector3 } = {
	Front = Vector3.zAxis,
	Back = -Vector3.zAxis,
	Left = -Vector3.xAxis,
	Right = Vector3.xAxis,
}

type Sprite = {
	character: Model,
	root: BasePart,
	humanoid: Humanoid,
	foot: Part,
	card: Part,
	label: ImageLabel,
	facing: string,
	clock: number,
	hiding: RBXScriptConnection,
}

local CharacterSprites = {}
local sprites: { [Model]: Sprite } = {}

local function hide(item: Instance)
	if item:IsA("BasePart") or item:IsA("Decal") then
		(item :: any).Transparency = 1
		if item:IsA("BasePart") then
			item.CastShadow = false
		end
	end
end

local function add(character: Model)
	local root = character:WaitForChild("HumanoidRootPart", 10) :: BasePart?
	local humanoid = character:WaitForChild("Humanoid", 10) :: Humanoid?
	if not root or not humanoid or sprites[character] then
		return
	end
	for _, item in character:GetDescendants() do
		hide(item)
	end
	humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

	local foot = SpriteCard.shadow("SpriteFoot")
	local card, frame = SpriteCard.new("SpriteCard", STUDS, STUDS, Vector2.new(CELL, CELL))
	local label = SpriteCard.image(frame)
	label.Position = UDim2.fromScale(0, 1 - FOOT) -- kaki tepat di tanah
	foot.Parent = workspace
	card.Parent = workspace

	sprites[character] = {
		character = character,
		root = root,
		humanoid = humanoid,
		foot = foot,
		card = card,
		label = label,
		facing = "Front",
		clock = 0,
		hiding = character.DescendantAdded:Connect(hide),
	}
end

local function remove(character: Model)
	local sprite = sprites[character]
	if sprite then
		sprites[character] = nil
		sprite.hiding:Disconnect()
		sprite.foot:Destroy()
		sprite.card:Destroy()
	end
end

-- Arah hadap dari gerakan. Arah lama dipertahankan saat jalan serong supaya sprite tidak kedip.
local function facingFor(velocity: Vector3, previous: string): string
	local x, z = math.abs(velocity.X), math.abs(velocity.Z)
	local sideways = previous == "Left" or previous == "Right"
	if x > z * (if sideways then 0.8 else 1.2) then
		return if velocity.X < 0 then "Left" else "Right"
	end
	return if velocity.Z < 0 then "Back" else "Front"
end

local function draw(sprite: Sprite, dt: number)
	local root = sprite.root
	-- Pemain sendiri memakai arah tombol, supaya tidak berkedip saat mentok di tembok. Pemain lain memakai kecepatannya.
	local mine = sprite.character == Players.LocalPlayer.Character
	local velocity = if mine then sprite.humanoid.MoveDirection else root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
	local moving = velocity.Magnitude > (if mine then 0.1 else 1)
	if moving then
		sprite.facing = facingFor(velocity, sprite.facing)
		sprite.clock += dt
	else
		sprite.clock = 0
	end
	local clip = if moving then WALK else IDLE
	local frame = math.floor(sprite.clock * clip.fps) % clip.frames
	local top = ROW[sprite.facing] * CELL
	local label = sprite.label
	label.Image = clip.image
	if sprite.facing == "Right" then
		label.ImageRectOffset = Vector2.new((frame + 1) * CELL, top)
		label.ImageRectSize = Vector2.new(-CELL, CELL)
	else
		label.ImageRectOffset = Vector2.new(frame * CELL, top)
		label.ImageRectSize = Vector2.new(CELL, CELL)
	end
	local feet = root.Position.Y - root.Size.Y / 2 - sprite.humanoid.HipHeight
	local ground = Vector3.new(root.Position.X, feet, root.Position.Z)
	sprite.card.CFrame = CFrame.new(ground)
	sprite.foot.CFrame = CFrame.new(ground + SpriteCard.SHADOW_OFFSET)
end

-- Arah hadap pemain sendiri.
function CharacterSprites.facing(): Vector3
	local character = Players.LocalPlayer.Character
	local sprite = character and sprites[character]
	return DIRECTION[if sprite then sprite.facing else "Front"]
end

function CharacterSprites.face(direction: Vector3)
	local character = Players.LocalPlayer.Character
	local sprite = character and sprites[character]
	if sprite then
		sprite.facing = facingFor(direction, sprite.facing)
	end
end

function CharacterSprites.start()
	local function track(player: Player)
		player.CharacterAdded:Connect(add)
		player.CharacterRemoving:Connect(remove)
		if player.Character then
			task.spawn(add, player.Character)
		end
	end
	Players.PlayerAdded:Connect(track)
	for _, player in Players:GetPlayers() do
		track(player)
	end
	RunService.RenderStepped:Connect(function(dt)
		for _, sprite in sprites do
			draw(sprite, dt)
		end
	end)
end

return CharacterSprites
