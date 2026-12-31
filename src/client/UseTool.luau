--!strict
-- Memilih petak yang dituju, menandainya, dan memakai barang di tangan.
-- Dengan mouse petaknya yang ditunjuk. Tanpa mouse, atau kalau terlalu jauh, petak di depan pemain.
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Shared = ReplicatedStorage.Shared
local Bag = require(Shared.Bag)
local Config = require(Shared.Config).Farming
local Crops = require(Shared.Crops)
local Field = require(Shared.Field)
local Items = require(Shared.Items)
local BagView = require(script.Parent.BagView)
local CharacterSprites = require(script.Parent.CharacterSprites)
local Effects = require(script.Parent.Effects)
local Hud = require(script.Parent.Hud)
local PixelArt = require(script.Parent.PixelArt)
local Prompts = require(script.Parent.Prompts)
local SpriteCard = require(script.Parent.SpriteCard)

local TILE = require(Shared.Config).TileSize
local FRONT = 2.6 -- titik di depan pemain yang dianggap dituju, dalam stud
local FRONT_RADIUS = 2.4
local REPEAT = 0.2 -- jeda saat tombol ditahan
local RETRY = 0.6 -- jangan mengulang aksi yang sama di petak yang sama sebelum server menjawab
local EDGE = 0.16
local READY, IDLE = Color3.fromRGB(255, 236, 150), Color3.fromRGB(214, 200, 180)
local DIRT, WATER, LEAF = Color3.fromRGB(134, 94, 70), Color3.fromRGB(104, 184, 240), Color3.fromRGB(110, 176, 76)

local UseTool = {}
local player = Players.LocalPlayer
local pointer: InputAction
local target: BasePart? = nil
local lastTile: BasePart? = nil
local lastAction, lastTime = "", 0

local function flat(offset: Vector3): Vector3
	return offset * Vector3.new(1, 0, 1)
end

local function rootOf(): BasePart?
	local character = player.Character
	return character and character:FindFirstChild("HumanoidRootPart") :: BasePart?
end

local function tileAtPointer(tiles: { Instance }): BasePart?
	local position = pointer:GetState() :: Vector2
	local ray = workspace.CurrentCamera:ViewportPointToRay(position.X, position.Y)
	for _, tile in tiles do
		if tile:IsA("BasePart") then
			local top = tile.Position.Y + tile.Size.Y / 2
			local hit = ray.Origin + ray.Direction * ((top - ray.Origin.Y) / ray.Direction.Y)
			local inside = tile.CFrame:PointToObjectSpace(hit)
			local half = TILE / 2
			if math.abs(inside.X) < half and math.abs(inside.Z) < half then
				return tile
			end
		end
	end
	return nil
end

local function findTarget(): BasePart?
	local root, folder = rootOf(), Field.folder()
	if not root or not folder or Hud.menu() then
		return nil
	end
	local tiles = folder:GetChildren()
	if UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
		local tile = tileAtPointer(tiles)
		if tile and flat(tile.Position - root.Position).Magnitude <= Config.Reach then
			return tile
		end
	end
	local front = root.Position + CharacterSprites.facing() * FRONT
	local best, nearest: BasePart? = FRONT_RADIUS, nil
	for _, tile in tiles do
		if tile:IsA("BasePart") then
			local distance = flat(tile.Position - front).Magnitude
			if distance < best then
				best, nearest = distance, tile
			end
		end
	end
	return nearest
end

-- Klik mouse di atas tombol atau panel tidak boleh ikut mencangkul. Di layar sentuh aksinya memang dari tombol.
-- Tombol E dan X dipakai untuk ajakan di dekat pemain (misalnya belanja) kalau ada.
local function blocked(): boolean
	local input = UserInputService.PreferredInput
	if input == Enum.PreferredInput.Touch then
		return false
	elseif not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
		return Prompts.active()
	end
	local mouse = UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
	for _, item in (player :: any).PlayerGui:GetGuiObjectsAtPosition(mouse.X, mouse.Y) do
		if item.Active then
			return true
		end
	end
	return false
end

-- Kenapa barang ini tidak bisa dipakai di petak ini.
local function hint(itemId: string?, state: Field.State): string?
	local item = itemId and Items[itemId]
	if item and not state.tilled and (item.crop or item.tool == "Can") then
		return "Cangkul dulu tanahnya"
	elseif item and item.tool == "Can" and state.wet then
		return "Tanahnya masih basah"
	end
	return nil
end

local function use(first: boolean, event: RemoteEvent)
	local root, tile = rootOf(), target
	if not root or not tile or blocked() then
		return
	end
	local slot = BagView.selected()
	local itemId = Bag.get(player, slot)
	local state = Field.read(tile)
	local action = Field.actionFor(itemId, state)
	if not action then
		local text = if first then hint(itemId, state) else nil
		if text then
			Hud.notify(text)
		end
		return
	end
	local now = os.clock()
	if tile == lastTile and action == lastAction and now - lastTime < RETRY then
		return
	end
	lastTile, lastAction, lastTime = tile, action, now
	event:FireServer(slot, tile)

	CharacterSprites.face(flat(tile.Position - root.Position))
	local ground = tile.Position + Vector3.new(0, tile.Size.Y / 2, 0)
	if action == "Harvest" then
		local crop = Crops[state.crop :: string]
		if Bag.room(player, crop.product) >= crop.yield then
			Effects.burst(ground, LEAF)
			Effects.rise(crop.product, ground)
		end
	elseif action == "Plant" then
		Effects.burst(ground, DIRT)
	else
		local feet = Vector3.new(root.Position.X, ground.Y, root.Position.Z)
		Effects.swing(itemId :: string, feet, CharacterSprites.facing())
		task.delay(0.12, Effects.burst, ground, if action == "Water" then WATER else DIRT)
	end
end

-- Bingkai di sekeliling petak yang dituju.
local function marker(): (BasePart?, boolean) -> ()
	local edges: { Part } = {}
	for index = 1, 4 do
		local edge = SpriteCard.holder("Penanda", Vector3.one)
		edge.Material = Enum.Material.SmoothPlastic
		edges[index] = edge
	end
	return function(tile: BasePart?, ready: boolean)
		for index, edge in edges do
			edge.Parent = if tile then workspace else nil
			if tile then
				local size = tile.Size + Vector3.new(EDGE * 2, 0, EDGE * 2)
				local side = if index % 2 == 0 then 1 else -1
				local along = index <= 2
				edge.Size = if along then Vector3.new(size.X, 0.1, EDGE) else Vector3.new(EDGE, 0.1, size.Z)
				local offset = if along
					then Vector3.new(0, 0, side * (size.Z - EDGE) / 2)
					else Vector3.new(side * (size.X - EDGE) / 2, 0, 0)
				edge.CFrame = tile.CFrame * CFrame.new(offset + Vector3.new(0, tile.Size.Y / 2 + 0.05, 0))
				edge.Color = if ready then READY else IDLE
				edge.Transparency = if ready then 0 else 0.6
			end
		end
	end
end

-- Tombol aksi untuk layar sentuh, gambarnya mengikuti barang di tangan.
local function touchButton(): (TextButton, ImageLabel)
	local button = Instance.new("TextButton")
	button.Name = "Aksi"
	button.AnchorPoint = Vector2.new(1, 1)
	button.Position = UDim2.new(1, -16, 1, -80) -- tepat di atas hotbar
	button.Size = UDim2.fromOffset(96, 96)
	button.AutoButtonColor = false
	button.BackgroundColor3 = Hud.PAPER
	button.BackgroundTransparency = 0.25
	button.BorderSizePixel = 0
	button.Text = ""
	Hud.border(button, 4)
	Hud.fit(button)
	local icon = SpriteCard.image(button)
	icon.AnchorPoint = Vector2.new(0.5, 0.5)
	icon.Position = UDim2.fromScale(0.5, 0.5)
	icon.Size = UDim2.fromOffset(64, 64)
	button.Parent = Hud.gui
	return button, icon
end

function UseTool.start()
	local event = ReplicatedStorage:WaitForChild("UseItem") :: RemoteEvent
	local inputs = ReplicatedStorage:WaitForChild("Inputs"):WaitForChild("Gameplay")
	local action = inputs:WaitForChild("UseTool") :: InputAction
	pointer = inputs:WaitForChild("Pointer") :: InputAction

	local button, icon = touchButton();
	(action:WaitForChild("Touch") :: InputBinding).UIButton = button

	local holding = 0
	action.Pressed:Connect(function()
		holding += 1
		local press = holding
		use(true, event)
		while true do
			task.wait(REPEAT)
			if holding ~= press then
				break
			end
			use(false, event)
		end
	end)
	action.Released:Connect(function()
		holding += 1
	end)

	local mark = marker()
	RunService.RenderStepped:Connect(function()
		target = findTarget()
		local itemId = Bag.get(player, BagView.selected())
		mark(target, target ~= nil and Field.actionFor(itemId, Field.read(target)) ~= nil)
		button.Visible = UserInputService.PreferredInput == Enum.PreferredInput.Touch and not Hud.menu()
		icon.Visible = itemId ~= nil
		if itemId then
			icon.ImageContent = PixelArt.get(itemId)
		end
	end)
end

return UseTool
