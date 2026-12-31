-- Tes: pasang NPC kita di StarterTown. Tinggi 4 stud dan cahaya di bawah ini hasil tes di Studio (31 Des 2026).
-- NPC menengok ke pemain kalau pemainnya dekat, selain itu menghadap kamera.
local AssetService = game:GetService("AssetService")
local EncodingService = game:GetService("EncodingService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local SpritePose = require(ReplicatedStorage:WaitForChild("GameShared"):WaitForChild("SpritePose"))
local gambar = ReplicatedStorage:WaitForChild("GambarNPC")

local TINGGI_PIKSEL = 122
local JARAK_NENGOK = 9
local DAFTAR = {
	{ "pandai_besi" }, { "pedagang" }, { "marketplace" }, { "kepala_desa", 0.9 }, { "quest" },
	{ "tukang_kayu" }, { "peternak" }, { "nelayan" }, { "penjahit" }, { "koki" },
}

-- Tinggi NPC dalam stud, bisa diganti saat tes lewat atribut Workspace.TinggiNPC.
local function tinggi(): number
	return workspace:GetAttribute("TinggiNPC") or 4
end

local function muat(nama: string): (Content, Vector2)
	local isi = require(gambar:WaitForChild(nama)) :: any
	local ukuran = Vector2.new(isi.w, isi.h)
	local image = AssetService:CreateEditableImage({ Size = ukuran })
	image:WritePixelsBuffer(Vector2.zero, ukuran, EncodingService:Base64Decode(buffer.fromstring(isi.data)))
	return Content.fromObject(image), ukuran
end

local folder = Instance.new("Folder")
folder.Name = "NpcTes"
folder.Parent = workspace
local gui = Players.LocalPlayer:WaitForChild("PlayerGui")
local semua = {}

for i, item in DAFTAR do
	local nama, skala = item[1], item[2] or 1
	local kaki = Instance.new("Part")
	kaki.Name = nama
	kaki.Anchored, kaki.CanCollide, kaki.CanQuery, kaki.CanTouch, kaki.CastShadow = true, false, false, false, false
	kaki.Transparency = 1
	kaki.Size = Vector3.new(2.6, 0.05, 1.4)
	kaki.Position = Vector3.new(271 + (i - 1) * 4, 0.1, -1)
	local bayang = Instance.new("Decal")
	bayang.Face = Enum.NormalId.Top
	bayang.Texture = SpritePose.image(SpritePose.BLOB_IMAGE)
	bayang.Color3 = Color3.new()
	bayang.Transparency = 0.55
	bayang.Parent = kaki
	kaki.Parent = folder

	local papan = Instance.new("BillboardGui")
	papan.Name = "Npc_" .. nama
	papan.Adornee = kaki
	papan.LightInfluence = 0.3
	papan.Brightness = 0.3
	papan.ResetOnSpawn = false
	local label = Instance.new("ImageLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromScale(1, 1)
	label.ImageColor3 = Color3.fromRGB(255, 236, 222)
	label.ResampleMode = Enum.ResamplerMode.Pixelated
	label.Parent = papan
	papan.Parent = gui

	local rupa = {}
	for _, arah in { "depan", "belakang", "samping" } do
		local isi, ukuran = muat(nama .. "_" .. arah)
		rupa[arah] = { isi = isi, ukuran = ukuran }
	end
	table.insert(semua, { nama = nama, skala = skala, kaki = kaki, papan = papan, label = label, rupa = rupa })
end

local GAMBAR_ARAH = { FR = "depan", BK = "belakang", LS = "samping", RS = "samping" }
RunService.RenderStepped:Connect(function()
	local karakter = Players.LocalPlayer.Character
	local root = karakter and karakter:FindFirstChild("HumanoidRootPart") :: BasePart?
	local studPerPiksel = tinggi() / TINGGI_PIKSEL
	for _, n in semua do
		local arah = "FR"
		local paksa = workspace:GetAttribute("ArahNPC")
		if paksa then
			arah = paksa
		elseif root then
			local beda = (root.Position - n.kaki.Position) * Vector3.new(1, 0, 1)
			if beda.Magnitude < JARAK_NENGOK then
				arah = SpritePose.facing(beda.Unit, n.arah)
			end
		end
		local s = studPerPiksel * n.skala
		if arah ~= n.arah or s ~= n.s then
			n.arah, n.s = arah, s
			local r = n.rupa[GAMBAR_ARAH[arah]]
			n.label.ImageContent = r.isi
			if arah == "RS" then
				n.label.ImageRectOffset, n.label.ImageRectSize = Vector2.new(r.ukuran.X, 0), Vector2.new(-r.ukuran.X, r.ukuran.Y)
			else
				n.label.ImageRectOffset, n.label.ImageRectSize = Vector2.zero, r.ukuran
			end
			n.papan.Size = UDim2.fromScale(r.ukuran.X * s, r.ukuran.Y * s)
			n.papan.StudsOffsetWorldSpace = Vector3.new(0, r.ukuran.Y * s / 2, 0)
		end
	end
end)
print("NpcTes: " .. #semua .. " NPC terpasang")
