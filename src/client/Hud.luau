--!strict
-- Dasar tampilan layar: satu ScreenGui, warna, huruf piksel, ukuran untuk HP, menu yang terbuka, dan pemberitahuan singkat.
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local WIDEST = 650 -- lebar bagian terbesar sebelum diperkecil

local Hud = {
	DARK = Color3.fromRGB(59, 36, 40),
	WOOD = Color3.fromRGB(122, 78, 56),
	PAPER = Color3.fromRGB(212, 170, 122),
	LIGHT = Color3.fromRGB(255, 244, 214),
	GOLD = Color3.fromRGB(255, 214, 92),
	BLUE = Color3.fromRGB(120, 206, 255),
	SLOT = 56,
	FONT = Font.new("rbxasset://fonts/families/PressStart2P.json"),
	gui = Instance.new("ScreenGui"),
}

local scales: { UIScale } = {}
local notices: Frame
local menu: GuiObject? = nil
local menuListeners: { () -> () } = {}

local function currentScale(): number
	local view = workspace.CurrentCamera.ViewportSize
	return math.min(math.clamp(view.Y / 800, 0.8, 1.6), view.X / WIDEST)
end

-- Membuat bagian layar ikut membesar dan mengecil sesuai ukuran layar.
function Hud.fit(part: GuiObject)
	local scale = Instance.new("UIScale")
	scale.Scale = currentScale()
	scale.Parent = part
	table.insert(scales, scale)
end

function Hud.border(part: GuiObject, thickness: number): UIStroke
	local stroke = Instance.new("UIStroke")
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.LineJoinMode = Enum.LineJoinMode.Miter
	stroke.Color = Hud.DARK
	stroke.Thickness = thickness
	stroke.Parent = part
	return stroke
end

function Hud.text(parent: Instance, size: number): TextLabel
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.FontFace = Hud.FONT
	label.TextSize = size
	label.TextColor3 = Hud.LIGHT
	label.Text = ""
	local outline = Instance.new("UIStroke")
	outline.Color = Hud.DARK
	outline.Thickness = 2
	outline.LineJoinMode = Enum.LineJoinMode.Miter
	outline.Parent = label
	label.Parent = parent
	return label
end

-- Kotak kayu. Klik di atasnya tidak ikut mencangkul tanah di belakangnya.
function Hud.box(name: string, parent: Instance): Frame
	local frame = Instance.new("Frame")
	frame.Name = name
	frame.Active = true
	frame.BackgroundColor3 = Hud.WOOD
	frame.BorderSizePixel = 0
	Hud.border(frame, 4)
	frame.Parent = parent
	return frame
end

function Hud.button(name: string, parent: Instance): (TextButton, UIStroke)
	local button = Instance.new("TextButton")
	button.Name = name
	button.AutoButtonColor = false
	button.BackgroundColor3 = Hud.PAPER
	button.BorderSizePixel = 0
	button.FontFace = Hud.FONT
	button.Size = UDim2.fromOffset(Hud.SLOT, Hud.SLOT)
	button.Text = ""
	button.TextColor3 = Hud.DARK
	button.TextSize = 12
	local border = Hud.border(button, 3)
	button.Parent = parent
	return button, border
end

-- Ukuran ikon sebaiknya kelipatan 16 supaya pikselnya rata.
function Hud.icon(parent: Instance, size: number): ImageLabel
	local icon = Instance.new("ImageLabel")
	icon.AnchorPoint = Vector2.new(0.5, 0.5)
	icon.BackgroundTransparency = 1
	icon.Position = UDim2.fromScale(0.5, 0.5)
	icon.ResampleMode = Enum.ResamplerMode.Pixelated
	icon.Size = UDim2.fromOffset(size, size)
	icon.Parent = parent
	return icon
end

-- 12500 menjadi "12.500".
function Hud.number(value: number): string
	local text = tostring(value):reverse():gsub("(%d%d%d)", "%1."):reverse()
	return (text:gsub("^%.", ""))
end

-- Membuka menu dan menutup menu lain. Tanpa isi berarti menutup semuanya.
function Hud.show(panel: GuiObject?)
	if menu then
		menu.Visible = false
	end
	menu = panel
	if panel then
		panel.Visible = true
	else
		GuiService.SelectedObject = nil
	end
	for _, listener in menuListeners do
		listener()
	end
end

function Hud.menu(): GuiObject?
	return menu
end

function Hud.onMenu(listener: () -> ())
	table.insert(menuListeners, listener)
end

-- Tulisan singkat di atas hotbar, misalnya "+2 Wortel".
function Hud.notify(text: string)
	local label = Hud.text(notices, 18)
	label.Size = UDim2.fromOffset(500, 28)
	label.Text = text
	task.delay(1.4, function()
		local info = TweenInfo.new(0.4)
		TweenService:Create(label, info, { TextTransparency = 1 }):Play()
		local outline = label:FindFirstChildOfClass("UIStroke")
		if outline then
			TweenService:Create(outline, info, { Transparency = 1 }):Play()
		end
		task.wait(0.4)
		label:Destroy()
	end)
end

function Hud.start()
	Hud.gui.Name = "Hud"
	Hud.gui.ResetOnSpawn = false
	Hud.gui.DisplayOrder = 10
	Hud.gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	Hud.gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	notices = Instance.new("Frame")
	notices.Name = "Pemberitahuan"
	notices.BackgroundTransparency = 1
	notices.AnchorPoint = Vector2.new(0.5, 1)
	notices.Position = UDim2.new(0.5, 0, 0.72, 0)
	notices.Size = UDim2.fromOffset(500, 120)
	local list = Instance.new("UIListLayout")
	list.VerticalAlignment = Enum.VerticalAlignment.Bottom
	list.HorizontalAlignment = Enum.HorizontalAlignment.Center
	list.Parent = notices
	Hud.fit(notices)
	notices.Parent = Hud.gui

	local close = ReplicatedStorage:WaitForChild("Inputs"):WaitForChild("Gameplay"):WaitForChild("CloseMenu") :: InputAction
	close.Pressed:Connect(function()
		Hud.show(nil)
	end)
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
		for _, scale in scales do
			scale.Scale = currentScale()
		end
	end)
	task.spawn(function()
		local event = ReplicatedStorage:WaitForChild("Notice") :: RemoteEvent
		event.OnClientEvent:Connect(Hud.notify)
	end)
end

return Hud
