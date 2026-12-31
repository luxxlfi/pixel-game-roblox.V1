--!strict
-- Menggambar lahan sebagai satu hamparan: tanah polos, tanah yang sudah dicangkul, tanah basah, dan tanamannya.
-- Part petaknya hanya menandai tempat. Gambarnya ada di satu papan di atas semua petak.
local AssetService = game:GetService("AssetService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage.Shared
local Field = require(Shared.Field)
local FieldShape = require(script.Parent.FieldShape)
local GroundArt = require(script.Parent.GroundArt)
local PixelArt = require(script.Parent.PixelArt)
local SpriteCard = require(script.Parent.SpriteCard)

local SIZE = require(Shared.Config).TileSize
local PLANT = 1.6 -- lebar satu tanaman, dalam stud. Satu petak berisi 2 baris, masing-masing 2 tanaman.
local ROWS = { -0.75, 0.6 }
local MAX_IMAGE = 1024 -- batas ukuran gambar dari Roblox
local ABOVE = 0.02 -- papan sedikit di atas petak
-- Roblox mengurutkan gambar tembus pandang dari titik tengah part. Papannya dibuat sangat tebal ke bawah,
-- jadi titik tengahnya jauh dari kamera dan tanahnya selalu digambar sebelum tanaman dan pemain.
local THICK = 100

type View = { tile: BasePart, col: number, row: number, tilled: boolean, wet: boolean, crop: string, cards: { Part } }
type Board = { part: Part, image: EditableImage, scale: number }

local FieldView = {}
local views: { [BasePart]: View } = {}
local grid: { [string]: View } = {}
local board: Board? = nil

local function at(col: number, row: number): View?
	return grid[`{col},{row}`]
end

local function paint(view: View)
	local target = board
	if not target then
		return
	end
	local ground = FieldShape.get(function(col, row)
		return at(view.col + col, view.row + row) ~= nil
	end)
	local bed = if view.tilled
		then FieldShape.get(function(col, row)
			local other = at(view.col + col, view.row + row)
			return other ~= nil and other.tilled
		end)
		else nil
	local soil = if view.wet then GroundArt.WET else GroundArt.TILLED
	local edge = if view.wet then GroundArt.WET_EDGE else GroundArt.TILLED_EDGE
	local left, top = view.col * GroundArt.TILE, view.row * GroundArt.TILE
	GroundArt.paint(target.image, left, top, GroundArt.TILE, GroundArt.TILE, target.scale, function(x, y)
		local index = y * GroundArt.TILE + x + 1
		if ground[index] == 0 then
			return 0
		elseif ground[index] == 1 then
			return GroundArt.DIRT_EDGE
		elseif not bed or bed[index] == 0 then
			return GroundArt.dirt(left + x, top + y)
		elseif bed[index] == 1 then
			return edge
		end
		return GroundArt.pick(soil, x, y)
	end)
end

local function clear(view: View)
	for _, card in view.cards do
		card:Destroy()
	end
	table.clear(view.cards)
end

local function addPlants(view: View)
	local ground = view.tile.Position + Vector3.new(0, view.tile.Size.Y / 2, 0)
	for _, z in ROWS do
		local card, frame = SpriteCard.new("Tanaman", PLANT * 2, PLANT, Vector2.new(128, 64))
		for side = 0, 1 do
			local label = SpriteCard.image(frame)
			label.Size = UDim2.fromScale(0.5, 1)
			label.Position = UDim2.fromScale(side / 2, 0)
			label.ImageContent = PixelArt.get(view.crop)
		end
		card.CFrame = CFrame.new(ground + Vector3.new(0, 0, z))
		card.Parent = workspace
		table.insert(view.cards, card)
	end
end

local function refresh(view: View)
	local state = Field.read(view.tile)
	local crop = if state.crop then state.crop .. Field.stage(state.growth) else ""
	if crop ~= view.crop then
		view.crop = crop
		clear(view)
		if crop ~= "" then
			addPlants(view)
		end
	end
	local reshaped = state.tilled ~= view.tilled
	if not reshaped and state.wet == view.wet then
		return
	end
	view.tilled, view.wet = state.tilled, state.wet
	paint(view)
	if reshaped then
		-- Pinggir petak tetangga ikut berubah supaya tetap nyambung.
		for _, step in FieldShape.NEIGHBORS do
			local other = at(view.col + step[1], view.row + step[2])
			if other then
				paint(other)
			end
		end
	end
end

-- Menata ulang papan setiap kali jumlah petak berubah.
local function rebuild()
	local low, high = Vector3.one * math.huge, -Vector3.one * math.huge
	for tile in views do
		low = low:Min(tile.Position)
		high = high:Max(tile.Position)
	end
	if board then
		board.part:Destroy()
		board.image:Destroy()
		board = nil
	end
	table.clear(grid)
	if not next(views) then
		return
	end
	for tile, view in views do
		view.col = math.round((tile.Position.X - low.X) / SIZE)
		view.row = math.round((tile.Position.Z - low.Z) / SIZE)
		grid[`{view.col},{view.row}`] = view
	end
	local cols = math.round((high.X - low.X) / SIZE) + 1
	local rows = math.round((high.Z - low.Z) / SIZE) + 1
	local pixels = Vector2.new(cols, rows) * GroundArt.TILE
	local scale = math.max(1, MAX_IMAGE // math.max(pixels.X, pixels.Y))
	local image = AssetService:CreateEditableImage({ Size = pixels * scale })

	local first = next(views) :: BasePart
	local part = SpriteCard.holder("PapanLahan", Vector3.new(cols * SIZE, THICK, rows * SIZE))
	-- Gambar di sisi atas part terbalik terhadap arah dunia, jadi partnya diputar setengah lingkaran.
	part.CFrame = CFrame.Angles(0, math.pi, 0) + Vector3.new(
		low.X + (cols - 1) * SIZE / 2,
		first.Position.Y + first.Size.Y / 2 + ABOVE - part.Size.Y / 2,
		low.Z + (rows - 1) * SIZE / 2
	)
	local decal = Instance.new("Decal")
	decal.Face = Enum.NormalId.Top
	decal.TextureContent = Content.fromObject(image)
	decal.Color3 = GroundArt.SOIL_TINT
	decal.Parent = part
	board = { part = part, image = image, scale = scale }
	for _, view in views do
		paint(view)
	end
	part.Parent = workspace
end

function FieldView.start()
	local folder = workspace:WaitForChild("Plot"):WaitForChild("Lahan")
	local waiting = false
	local function rebuildSoon()
		if not waiting then
			waiting = true
			task.defer(function()
				waiting = false
				rebuild()
			end)
		end
	end
	local function add(tile: Instance)
		if tile:IsA("BasePart") then
			local view: View = { tile = tile, col = 0, row = 0, tilled = false, wet = false, crop = "", cards = {} }
			views[tile] = view
			tile.Transparency = 1
			tile.AttributeChanged:Connect(function()
				refresh(view)
			end)
			refresh(view)
			rebuildSoon()
		end
	end
	folder.ChildAdded:Connect(add)
	folder.ChildRemoved:Connect(function(tile: any)
		local view = views[tile]
		if view then
			views[tile] = nil
			clear(view)
			rebuildSoon()
		end
	end)
	for _, tile in folder:GetChildren() do
		add(tile)
	end
	-- Tanaman tumbuh dan tanah mengering seiring waktu, tanpa ada atribut yang berubah.
	task.spawn(function()
		while true do
			task.wait(0.5)
			for _, view in views do
				refresh(view)
			end
		end
	end)
end

return FieldView
