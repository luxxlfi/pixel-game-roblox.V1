--!strict
-- Hotbar, uang, dan panel tas. Memindahkan barang: ketuk barangnya, lalu ketuk kotak tujuannya.
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")

local Bag = require(ReplicatedStorage.Shared.Bag)
local Items = require(ReplicatedStorage.Shared.Items)
local Hud = require(script.Parent.Hud)
local PixelArt = require(script.Parent.PixelArt)

local SLOT = Hud.SLOT
local GAP = 5
local PAD = 9
local TITLE = 30

type Slot = { button: TextButton, icon: ImageLabel, count: TextLabel, border: UIStroke, key: TextLabel? }

local BagView = {}
local player = Players.LocalPlayer
local slots: { Slot } = {}
local selected = 1
local held: number? = nil -- kotak yang sedang dipindahkan
local panel: Frame
local title: TextLabel
local itemName: TextLabel
local money: TextLabel
local nameShown = 0

local function rowSize(count: number): number
	return count * SLOT + (count - 1) * GAP + PAD * 2
end

local function nameOf(slot: number): string
	local id = Bag.get(player, slot)
	return if id then Items[id].name else ""
end

local function paint()
	for index, slot in slots do
		local id, count = Bag.get(player, index)
		slot.icon.Visible = id ~= nil
		if id then
			slot.icon.ImageContent = PixelArt.get(id)
		end
		slot.icon.ImageTransparency = if index == held then 0.6 else 0
		slot.count.Text = if count > 1 then tostring(count) else ""
		slot.border.Color = if index == held then Hud.BLUE elseif index == selected then Hud.GOLD else Hud.DARK
		slot.button.ZIndex = if index == held or index == selected then 2 else 1
	end
	title.Text = if held then nameOf(held) else "Tas"
	money.Text = Hud.number((player:GetAttribute("Uang") :: number?) or 0)
end

local function select(slot: number)
	selected = slot
	itemName.Text = nameOf(slot)
	itemName.Visible = Hud.menu() == nil
	local shown = os.clock()
	nameShown = shown
	task.delay(1.5, function()
		if nameShown == shown then
			itemName.Visible = false
		end
	end)
	paint()
end

local function toggle()
	if Hud.menu() then
		Hud.show(nil)
		return
	end
	Hud.show(panel)
	if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
		GuiService.SelectedObject = slots[selected].button
	end
end

local function tap(index: number, move: RemoteEvent)
	if not panel.Visible then
		select(index)
	elseif held then
		if held ~= index then
			move:FireServer(held, index)
		end
		held = nil
		paint()
	elseif Bag.get(player, index) then
		held = index
		paint()
	end
end

local function addSlot(index: number, parent: Frame, position: UDim2, move: RemoteEvent)
	local button, border = Hud.button("Kotak" .. index, parent)
	button.Position = position
	local count = Hud.text(button, 12)
	count.AnchorPoint = Vector2.new(1, 1)
	count.Position = UDim2.new(1, -3, 1, -2)
	count.Size = UDim2.fromOffset(SLOT, 14)
	count.TextXAlignment = Enum.TextXAlignment.Right
	count.ZIndex = 2
	slots[index] = { button = button, icon = Hud.icon(button, 48), count = count, border = border }
	if index <= Bag.HOTBAR then
		local key = Hud.text(button, 8)
		key.Position = UDim2.fromOffset(4, 4)
		key.Size = UDim2.fromOffset(8, 8)
		key.Text = tostring(index)
		key.ZIndex = 2
		slots[index].key = key
	end
	button.Activated:Connect(function()
		tap(index, move)
	end)
end

-- Membuat ulang kotak di panel sesuai ukuran tas. Tas besar memakai 10 kolom supaya tetap muat di layar HP.
local function layoutPanel(move: RemoteEvent)
	local extra = Bag.size(player) - Bag.HOTBAR
	for index = #slots, Bag.HOTBAR + 1, -1 do
		slots[index].button:Destroy()
		slots[index] = nil
	end
	held = nil
	local columns = if extra <= 15 then 5 else 10
	panel.Size = UDim2.fromOffset(rowSize(columns), TITLE + rowSize(math.ceil(extra / columns)))
	for index = 1, extra do
		local column, row = (index - 1) % columns, (index - 1) // columns
		local position = UDim2.fromOffset(PAD + column * (SLOT + GAP), TITLE + PAD + row * (SLOT + GAP))
		addSlot(Bag.HOTBAR + index, panel, position, move)
	end
	paint()
end

-- Kotak yang sedang dipegang pemain.
function BagView.selected(): number
	return selected
end

function BagView.start()
	local move = ReplicatedStorage:WaitForChild("MoveItem") :: RemoteEvent
	local inputs = ReplicatedStorage:WaitForChild("Inputs"):WaitForChild("Gameplay")

	local hotbar = Hud.box("Hotbar", Hud.gui)
	hotbar.AnchorPoint = Vector2.new(0.5, 1)
	hotbar.Position = UDim2.new(0.5, 0, 1, -12)
	hotbar.Size = UDim2.fromOffset(rowSize(Bag.HOTBAR), rowSize(1))
	Hud.fit(hotbar)
	for index = 1, Bag.HOTBAR do
		addSlot(index, hotbar, UDim2.fromOffset(PAD + (index - 1) * (SLOT + GAP), PAD), move)
	end

	panel = Hud.box("Tas", hotbar)
	panel.AnchorPoint = Vector2.new(0.5, 1)
	panel.Position = UDim2.new(0.5, 0, 0, -14)
	panel.Visible = false
	title = Hud.text(panel, 14)
	title.Position = UDim2.fromOffset(PAD, PAD)
	title.Size = UDim2.new(1, -PAD * 2, 0, TITLE - PAD)
	title.TextXAlignment = Enum.TextXAlignment.Left

	local bagButton = Hud.button("BukaTas", hotbar)
	bagButton.Position = UDim2.new(1, 14, 0, PAD)
	Hud.icon(bagButton, 48).ImageContent = PixelArt.get("Tas")
	bagButton.Activated:Connect(toggle)

	local purse = Hud.box("Uang", hotbar)
	purse.Active = false
	purse.AnchorPoint = Vector2.new(1, 0)
	purse.Position = UDim2.new(0, -14, 0, PAD + 8)
	purse.Size = UDim2.fromOffset(116, 40)
	local coin = Hud.icon(purse, 32)
	coin.ImageContent = PixelArt.get("Koin")
	coin.Position = UDim2.new(0, 22, 0.5, 0)
	money = Hud.text(purse, 14)
	money.Position = UDim2.fromOffset(42, 0)
	money.Size = UDim2.new(1, -50, 1, 0)
	money.TextXAlignment = Enum.TextXAlignment.Right

	itemName = Hud.text(hotbar, 16)
	itemName.Position = UDim2.new(0.5, -250, 0, -30)
	itemName.Size = UDim2.fromOffset(500, 20)
	itemName.Visible = false

	for index = 1, Bag.HOTBAR do
		local action = inputs:WaitForChild("Slot" .. index) :: InputAction
		action.Pressed:Connect(function()
			select(index)
		end)
	end
	local toggleBag = inputs:WaitForChild("ToggleBag") :: InputAction
	toggleBag.Pressed:Connect(toggle)
	local cycle = inputs:WaitForChild("CycleSlot") :: InputAction
	cycle.StateChanged:Connect(function(value: number)
		if value ~= 0 and not Hud.menu() then
			-- Roda mouse ke atas berarti ke kiri, tombol R1 di gamepad berarti ke kanan.
			local gamepad = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
			local step = if (value > 0) == gamepad then 1 else -1
			select((selected - 1 + step) % Bag.HOTBAR + 1)
		end
	end)

	local function showKeys()
		for _, slot in slots do
			if slot.key then
				slot.key.Visible = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
			end
		end
	end
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(showKeys)
	showKeys()
	Hud.onMenu(function()
		held = nil
		itemName.Visible = false
		paint()
	end)
	player:GetAttributeChangedSignal(Bag.CAPACITY):Connect(function()
		layoutPanel(move)
	end)
	layoutPanel(move)
	player.AttributeChanged:Connect(paint)
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
end

return BagView
