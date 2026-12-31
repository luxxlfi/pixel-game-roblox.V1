--!strict
-- Layar toko NPC: tab Beli dan Jual. Terbuka dari ajakan di part bertag "Toko", tertutup kalau pemain menjauh.
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Bag = require(ReplicatedStorage.Shared.Bag)
local Items = require(ReplicatedStorage.Shared.Items)
local Prices = require(ReplicatedStorage.Shared.Prices)
local Hud = require(script.Parent.Hud)
local PixelArt = require(script.Parent.PixelArt)

local WIDTH, HEIGHT = 520, 286 -- setinggi ini masih muat di atas hotbar di HP kecil
local TOP = 54
local ROW = 52
local BULK = 10 -- jumlah untuk tombol beli banyak
local DIMMED = 0.55

type Row = { frame: Frame, price: TextLabel, owned: TextLabel, one: TextButton, many: TextButton }

local ShopView = {}
local player = Players.LocalPlayer
local panel: Frame
local list: ScrollingFrame
local empty: TextLabel
local tabs: { [string]: TextButton } = {}
local rows: { Row } = {}
local mode = "Buy"

local function setButton(button: TextButton, text: string, enabled: boolean)
	button.Text = text
	button.BackgroundTransparency = if enabled then 0 else DIMMED
	button.TextTransparency = if enabled then 0 else DIMMED
end

local function paint()
	if not panel.Visible then
		return
	end
	local money = (player:GetAttribute("Uang") :: number?) or 0
	local shown = 0
	for index, price in Prices do
		local row = rows[index]
		local owned = Bag.count(player, price.id)
		local cost = if mode == "Buy" then price.buy else price.sell
		row.frame.Visible = cost ~= nil and (mode == "Buy" or owned > 0)
		if cost and row.frame.Visible then
			shown += 1
			row.price.Text = Hud.number(cost)
			row.owned.Text = `Punya {owned}`
			if mode == "Buy" then
				setButton(row.one, "1", money >= cost)
				setButton(row.many, tostring(BULK), money >= cost * BULK)
			else
				setButton(row.one, "1", true)
				setButton(row.many, "Semua", true)
			end
		end
	end
	empty.Visible = shown == 0
	for name, tab in tabs do
		tab.BackgroundColor3 = if name == mode then Hud.GOLD else Hud.PAPER
	end
end

local function addRow(price: Prices.Price, trade: RemoteEvent): Row
	local frame = Instance.new("Frame")
	frame.Name = price.id
	frame.BackgroundColor3 = Hud.DARK
	frame.BackgroundTransparency = 0.65
	frame.BorderSizePixel = 0
	frame.Size = UDim2.new(1, -14, 0, ROW)
	local icon = Hud.icon(frame, 48)
	icon.ImageContent = PixelArt.get(price.id)
	icon.Position = UDim2.new(0, 34, 0.5, 0)
	local name = Hud.text(frame, 12)
	name.Position = UDim2.fromOffset(68, 7)
	name.Size = UDim2.fromOffset(200, 16)
	name.Text = Items[price.id].name
	name.TextXAlignment = Enum.TextXAlignment.Left
	local coin = Hud.icon(frame, 16)
	coin.ImageContent = PixelArt.get("Koin")
	coin.Position = UDim2.fromOffset(76, 37)
	local cost = Hud.text(frame, 12)
	cost.Position = UDim2.fromOffset(90, 29)
	cost.Size = UDim2.fromOffset(70, 16)
	cost.TextColor3 = Hud.GOLD
	cost.TextXAlignment = Enum.TextXAlignment.Left
	local owned = Hud.text(frame, 10)
	owned.Position = UDim2.fromOffset(156, 29)
	owned.Size = UDim2.fromOffset(120, 16)
	owned.TextXAlignment = Enum.TextXAlignment.Left

	local function button(label: string, right: number, width: number, amount: () -> number): TextButton
		local new = Hud.button(label, frame)
		new.AnchorPoint = Vector2.new(1, 0.5)
		new.Position = UDim2.new(1, -right, 0.5, 0)
		new.Size = UDim2.fromOffset(width, 40)
		new.Activated:Connect(function()
			local count = amount()
			if count > 0 then
				trade:FireServer(mode, price.id, count)
			end
		end)
		return new
	end
	local many = button("Banyak", 8, 78, function()
		return if mode == "Buy" then BULK else Bag.count(player, price.id)
	end)
	local one = button("Satu", 96, 56, function()
		return 1
	end)
	frame.Parent = list
	return { frame = frame, price = cost, owned = owned, one = one, many = many }
end

local function open()
	mode = "Buy"
	Hud.show(panel)
	paint()
	if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
		GuiService.SelectedObject = rows[1].one
	end
end

function ShopView.start()
	local trade = ReplicatedStorage:WaitForChild("Trade") :: RemoteEvent
	panel = Hud.box("Toko", Hud.gui:WaitForChild("Hotbar"))
	panel.AnchorPoint = Vector2.new(0.5, 1)
	panel.Position = UDim2.new(0.5, 0, 0, -14)
	panel.Size = UDim2.fromOffset(WIDTH, HEIGHT)
	panel.Visible = false

	for index, tab in { { "Buy", "Beli" }, { "Sell", "Jual" } } do
		local button = Hud.button(tab[1], panel)
		button.Position = UDim2.fromOffset(12 + (index - 1) * 108, 10)
		button.Size = UDim2.fromOffset(98, 36)
		button.Text = tab[2]
		button.Activated:Connect(function()
			mode = tab[1]
			paint()
		end)
		tabs[tab[1]] = button
	end
	local close = Hud.button("Tutup", panel)
	close.AnchorPoint = Vector2.new(1, 0)
	close.Position = UDim2.new(1, -12, 0, 10)
	close.Size = UDim2.fromOffset(36, 36)
	close.Text = "X"
	close.Activated:Connect(function()
		Hud.show(nil)
	end)

	list = Instance.new("ScrollingFrame")
	list.Name = "Daftar"
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.CanvasSize = UDim2.new()
	list.Position = UDim2.fromOffset(12, TOP)
	list.ScrollBarImageColor3 = Hud.PAPER
	list.ScrollBarThickness = 8
	list.ScrollingDirection = Enum.ScrollingDirection.Y
	list.Size = UDim2.new(1, -20, 1, -TOP - 8)
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 5)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = list
	list.Parent = panel
	for index, price in Prices do
		rows[index] = addRow(price, trade)
		rows[index].frame.LayoutOrder = index
	end
	empty = Hud.text(panel, 12)
	empty.Position = UDim2.fromOffset(0, 140)
	empty.Size = UDim2.new(1, 0, 0, 40)
	empty.Text = "Belum ada yang bisa dijual"

	player.AttributeChanged:Connect(paint)
	ProximityPromptService.PromptTriggered:Connect(function(prompt)
		if prompt.Parent and prompt.Parent:HasTag("Toko") then
			if Hud.menu() == panel then
				Hud.show(nil)
			else
				open()
			end
		end
	end)
	ProximityPromptService.PromptHidden:Connect(function(prompt)
		if Hud.menu() == panel and prompt.Parent and prompt.Parent:HasTag("Toko") then
			Hud.show(nil)
		end
	end)
end

return ShopView
