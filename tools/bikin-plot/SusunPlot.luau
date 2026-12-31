-- Menyusun map plot versi awal dari bahan demo. Dijalankan sekali di Studio (mode Edit), hasilnya disimpan di file place.
-- Setelah itu map diatur langsung di Studio. Menjalankan ini lagi akan MENGGANTI folder Plot, jadi jangan dipakai
-- kalau plotnya sudah diubah sendiri.
local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local ServerStorage = game:GetService("ServerStorage")

local KIRI, KANAN, BELAKANG, DEPAN = -80, 80, -60, 46
local acak = Random.new(11)

-- Bahan yang diambil dari demo: folder tujuan -> { nama baru = { area, folder, nama asli } }
local BAHAN = {
	Bangunan = {
		RumahPetani = { "GreenHills", "Props", "Farmhouse" },
		Kandang = { "StarterTown", "Buildings", "Stable" },
		Pondok = { "StarterTown", "Buildings", "Cottage" },
		RumahBukit = { "StarterTown", "Buildings", "HillHouse" },
		RumahTingkat = { "StarterTown", "Buildings", "TierHouse" },
		RumahDermaga = { "StarterTown", "Buildings", "QuayHouse" },
		RumahBesar = { "StarterTown", "Buildings", "RowansHouse" },
		TokoRoti = { "StarterTown", "Buildings", "Bakery" },
		Penginapan = { "StarterTown", "Buildings", "Inn" },
		Gudang = { "StarterTown", "Buildings", "TierShed" },
		MenaraLonceng = { "StarterTown", "Buildings", "BellTower" },
		Jembatan = { "GreenHills", "Props", "Bridge" },
	},
	Pohon = {
		Oak = { "GreenHills", "Trees", "oak" },
		Pinus = { "GreenHills", "Trees", "pine" },
		Cemara = { "GreenHills", "Trees", "cypress" },
		Semak = { "GreenHills", "Trees", "bush" },
		OakJauh = { "GreenHills", "Trees", "oak_soft" },
		PinusJauh = { "GreenHills", "Trees", "pine_soft" },
	},
	Tanaman = {
		Rumput = { "GreenHills", "Flowers", "grass_tuft" },
		Bunga = { "GreenHills", "Flowers", "flowers" },
		Ilalang = { "GreenHills", "Flowers", "fg_grass" },
		Pakis = { "GreenHills", "Flowers", "fg_fern" },
		Perdu = { "GreenHills", "Flowers", "fg_shrub" },
	},
	Barang = {
		Batu = { "GreenHills", "Props", "boulder" },
		Jerami = { "GreenHills", "Props", "haystack" },
		Pagar = { "GreenHills", "Props", "Fence" },
		Sumur = { "GreenHills", "Props", "Well" },
		Tong = { "GreenHills", "Props", "Barrel" },
		Kotak = { "GreenHills", "Props", "Crate" },
		Bangku = { "GreenHills", "Props", "Bench" },
		Papan = { "GreenHills", "Props", "StartSign" },
		LampuJalan = { "GreenHills", "Props", "StreetLamp" },
		Gerobak = { "StarterTown", "Props", "Cart" },
		TumpukanKayu = { "StarterTown", "Props", "Woodpile" },
		PotBunga = { "StarterTown", "Props", "Planter" },
		Ember = { "StarterTown", "Props", "Bucket" },
		Karung = { "StarterTown", "Props", "Sacks" },
		KiosPasar = { "StarterTown", "Props", "ProduceStall" },
		PapanPengumuman = { "StarterTown", "Props", "GuildBoard" },
	},
}

local function folder(nama: string, induk: Instance): Folder
	local f = Instance.new("Folder")
	f.Name = nama
	f.Parent = induk
	return f
end

local function siapkanBahan(): { [string]: Model }
	local lama = ServerStorage:FindFirstChild("Bahan")
	local daftar = {}
	if lama then
		for _, m in lama:GetDescendants() do
			if m:IsA("Model") and m.Parent.Parent == lama then
				daftar[m.Name] = m
			end
		end
		return daftar
	end
	local demo = ServerStorage:WaitForChild("_Demo")
	local wadah = folder("Bahan", ServerStorage)
	for jenis, isi in BAHAN do
		local f = folder(jenis, wadah)
		for nama, asal in isi do
			local m = demo[asal[1]][asal[2]]:FindFirstChild(asal[3]):Clone()
			m.Name = nama
			for _, d in m:GetDescendants() do
				for _, tag in d:GetTags() do
					d:RemoveTag(tag)
				end
			end
			for _, d in m:GetDescendants() do
				if d:IsA("BasePart") and d.Name == "Light" then
					d.Transparency = 1 -- bola penanda lampu, cahayanya tetap ada
				end
			end
			m:PivotTo(CFrame.new())
			if nama == "Pagar" then
				-- Pagarnya pendek dan bisa dilangkahi, jadi diberi penghalang tak terlihat yang ikut kalau pagarnya dipindah.
				local h = Instance.new("Part")
				h.Name = "Penghalang"
				h.Anchored, h.CanQuery, h.CastShadow, h.Transparency = true, false, false, 1
				h.Size = Vector3.new(3.6, 6, 0.6)
				h.CFrame = CFrame.new(0, 3, 0)
				h.Parent = m
			end
			m.Parent = f
			daftar[nama] = m
		end
	end
	return daftar
end

return function(): string
	local bahan = siapkanBahan()
	local lama = workspace:FindFirstChild("Plot")
	if lama then
		lama:Destroy()
	end
	local plot = Instance.new("Folder")
	plot.Name = "Plot"

	local function taruh(nama: string, x: number, z: number, induk: Instance, skala: number?, putar: number?, y: number?): Model
		local m = bahan[nama]:Clone()
		if skala and skala ~= 1 then
			m:ScaleTo(skala)
		end
		m:PivotTo(CFrame.new(x, y or 0, z) * CFrame.Angles(0, math.rad(putar or 0), 0))
		m.Parent = induk
		return m
	end
	local function balok(nama: string, material: string?, ukuran: Vector3, posisi: Vector3, induk: Instance, warna: Color3?): Part
		local p = Instance.new("Part")
		p.Name = nama
		p.Anchored = true
		p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
		p.Size = ukuran
		p.Position = posisi
		if material then
			local varian = game:GetService("MaterialService"):FindFirstChild(material, true) :: MaterialVariant
			p.Material = varian.BaseMaterial
			p.MaterialVariant = material
		else
			p.Material = Enum.Material.SmoothPlastic
		end
		p.Color = warna or Color3.new(1, 1, 1)
		p.Parent = induk
		return p
	end
	local function piringan(nama: string, material: string, x: number, z: number, r: number, atas: number, induk: Instance, warna: Color3): Part
		local p = balok(nama, material, Vector3.new(0.4, r * 2, r * 2), Vector3.new(x, atas - 0.2, z), induk, warna)
		p.Shape = Enum.PartType.Cylinder
		p.CFrame = CFrame.new(x, atas - 0.2, z) * CFrame.Angles(0, 0, math.rad(90))
		p.CanCollide = false
		p.CastShadow = false
		return p
	end

	local KAYU = (bahan.Pagar:FindFirstChild("FencePost") :: BasePart).Color

	-- Tanah
	local tanah = folder("Tanah", plot)
	local RUMPUT = Color3.fromRGB(176, 204, 150)
	balok("Rumput", "Kit_grass", Vector3.new(420, 2, 330), Vector3.new(0, -1, -40), tanah, RUMPUT)
	local JALAN = Color3.fromRGB(176, 160, 132)
	local nomor = 0
	local ruas: { { any } } = {}
	local function jalan(x1: number, z1: number, x2: number, z2: number, lebar: number)
		local dari, ke = Vector3.new(x1, 0, z1), Vector3.new(x2, 0, z2)
		local panjang = (ke - dari).Magnitude
		local n = math.max(1, math.floor(panjang / 3.2))
		table.insert(ruas, { dari, ke, lebar / 2 + 0.6 })
		for i = 0, n do
			local p = dari:Lerp(ke, i / n)
			nomor += 1
			local s = balok("Jalan", "Kit_path", Vector3.new(lebar + acak:NextNumber(-0.25, 0.25), 0.1, lebar + acak:NextNumber(-0.25, 0.25)),
				p + Vector3.new(acak:NextNumber(-0.12, 0.12), 0.005 + (nomor % 7) * 0.004, acak:NextNumber(-0.12, 0.12)), tanah, JALAN)
			s.CastShadow = false
			s.CanCollide = false
		end
	end

	local function diJalan(x: number, z: number): boolean
		local p = Vector3.new(x, 0, z)
		for _, r in ruas do
			local arah = r[2] - r[1]
			local t = math.clamp((p - r[1]):Dot(arah) / arah:Dot(arah), 0, 1)
			if (p - (r[1] + arah * t)).Magnitude < r[3] then
				return true
			end
		end
		return false
	end

	-- Rumah di tengah belakang
	local bangunan = folder("Bangunan", plot)
	local rumah = taruh("RumahPetani", 0, -24, bangunan)
	rumah.Name = "Rumah"
	local pintu = rumah:FindFirstChild("PlankedDoor", true) :: BasePart?
	local pintuX = if pintu then pintu.Position.X else 0
	local mukaZ = if pintu then pintu.Position.Z + 2 else -14
	jalan(pintuX, mukaZ, pintuX, 0, 4.4)
	jalan(pintuX, 0, 0, 24, 4.4)
	jalan(0, 24, 0, DEPAN + 20, 4.8)
	jalan(pintuX, -4, -44, -4, 3.8)
	jalan(pintuX, -4, 34, -4, 3.8)
	jalan(34, -4, 38, -50, 3.8)

	local hiasan = folder("Hiasan", plot)
	taruh("Sumur", 17, -13, hiasan)
	taruh("PotBunga", pintuX - 3.4, mukaZ - 1.2, hiasan)
	taruh("PotBunga", pintuX + 3.4, mukaZ - 1.2, hiasan)
	taruh("TumpukanKayu", -12.5, -17, hiasan)
	taruh("Tong", 10.5, -16.4, hiasan)
	taruh("Bangku", -7.5, -13.6, hiasan)
	taruh("LampuJalan", 4.2, 4, hiasan)
	taruh("LampuJalan", 4.2, DEPAN - 3, hiasan)

	-- Lahan awal: 8 x 4 kotak yang sudah dicangkul
	local lahan = folder("Lahan", plot)
	for baris = 0, 3 do
		for kolom = 0, 7 do
			local t = balok("Petak", "Kit_soil", Vector3.new(3.8, 0.16, 3.8), Vector3.new(-34 + kolom * 4, 0.03, 8 + baris * 4), lahan, Color3.fromRGB(168, 138, 116))
			t.CastShadow = false
			t:SetAttribute("Kolom", kolom + 1)
			t:SetAttribute("Baris", baris + 1)
		end
	end

	-- Pagar
	local pagar = folder("Pagar", plot)
	local function deretPagar(x1: number, z1: number, x2: number, z2: number)
		local dari, ke = Vector3.new(x1, 0, z1), Vector3.new(x2, 0, z2)
		local n = math.max(1, math.round((ke - dari).Magnitude / 3.2))
		local arah = (ke - dari).Unit
		local putar = if math.abs(arah.X) > math.abs(arah.Z) then 0 else 90
		for i = 0, n - 1 do
			local p = dari:Lerp(ke, (i + 0.5) / n)
			taruh("Pagar", p.X, p.Z, pagar, 1, putar)
		end
	end
	deretPagar(KIRI, DEPAN, -4.2, DEPAN)
	deretPagar(4.2, DEPAN, KANAN, DEPAN)

	-- Kandang di kiri, dengan halaman berpagar dan bukaan di kanan
	local kandang = taruh("Kandang", -58, -16, bangunan)
	kandang.Name = "KandangAyam"
	deretPagar(-72, 8, -44, 8)
	deretPagar(-72, -12, -72, 8)
	deretPagar(-44, -12, -44, -7.4)
	deretPagar(-44, -0.6, -44, 8)
	taruh("Jerami", -67, -9, hiasan)
	taruh("Jerami", -64.4, -10.4, hiasan, 0.8)
	taruh("Gerobak", -50, 4, hiasan)
	taruh("Ember", -52, -9, hiasan)

	-- Kolam di kanan, dengan dermaga kecil
	local kolam = folder("Kolam", plot)
	local BIBIR, AIR = Color3.fromRGB(150, 140, 120), Color3.fromRGB(168, 214, 222)
	local bulat = { { 56, 14, 11 }, { 64, 9, 8 }, { 48, 19, 7 } }
	for i, b in bulat do
		piringan("Tepi", "Kit_creekbed", b[1], b[2], b[3] + 1.5, 0.04 + i * 0.004, kolam, BIBIR)
	end
	for i, b in bulat do
		piringan("Air", "Kit_water", b[1], b[2], b[3], 0.08 + i * 0.004, kolam, AIR)
	end
	local dermaga = { x1 = 40, x2 = 50, z1 = 10.6, z2 = 13.6 }
	balok("Dermaga", "Kit_wood", Vector3.new(dermaga.x2 - dermaga.x1, 0.3, dermaga.z2 - dermaga.z1),
		Vector3.new((dermaga.x1 + dermaga.x2) / 2, 0.15, (dermaga.z1 + dermaga.z2) / 2), kolam, KAYU)
	local batas = folder("Batas", plot)
	local function dinding(x1: number, x2: number, z1: number, z2: number, nama: string)
		if x2 - x1 < 0.2 then
			return
		end
		local d = balok(nama, nil, Vector3.new(x2 - x1, 10, z2 - z1), Vector3.new((x1 + x2) / 2, 5, (z1 + z2) / 2), batas)
		d.Transparency = 1
		d.CastShadow = false
		d.CanQuery = false
	end
	-- Air tidak bisa diinjak, kecuali di atas dermaga: satu dinding tak terlihat per baris 1 stud.
	for z = -2, 28 do
		local kiri, kanan = math.huge, -math.huge
		for _, b in bulat do
			local dz = (z + 0.5) - b[2]
			local r = b[3] - 0.4
			if math.abs(dz) < r then
				local w = math.sqrt(r * r - dz * dz)
				kiri, kanan = math.min(kiri, b[1] - w), math.max(kanan, b[1] + w)
			end
		end
		if kanan > kiri then
			if z + 1 > dermaga.z1 and z < dermaga.z2 then
				kiri = math.max(kiri, dermaga.x2)
			end
			dinding(kiri, kanan, z, z + 1, "BatasAir")
		end
	end
	for _, b in { { 44, 3, 1.1 }, { 71, 18, 1.3 }, { 58, 27, 0.9 }, { 39, 25, 0.8 } } do
		taruh("Batu", b[1], b[2], kolam, b[3])
	end
	for _, b in { { 47, 3.4 }, { 66.5, 19 }, { 70, 3 }, { 42.6, 27 }, { 53, 27.4 }, { 73, 12 } } do
		taruh("Ilalang", b[1], b[2], kolam, acak:NextNumber(0.45, 0.65))
	end

	-- Mulut gua di belakang kanan
	local gua = folder("Gua", plot)
	local TEBING = Color3.fromRGB(150, 146, 144)
	local gx, gz = 38, BELAKANG
	balok("TebingKiri", "Kit_rockface", Vector3.new(15, 11, 12), Vector3.new(gx - 10.7, 5.5, gz - 3), gua, TEBING)
	balok("TebingKanan", "Kit_rockface", Vector3.new(17, 9.4, 12), Vector3.new(gx + 11.7, 4.7, gz - 3.4), gua, TEBING)
	balok("TebingAtas", "Kit_rockface", Vector3.new(6.6, 5, 12), Vector3.new(gx, 8.9, gz - 3.2), gua, TEBING)
	balok("TebingBelakang", "Kit_rockface", Vector3.new(30, 15, 8), Vector3.new(gx - 1, 7.5, gz - 12), gua, TEBING)
	local gelap = balok("Lubang", nil, Vector3.new(6.6, 6.6, 0.4), Vector3.new(gx, 3.3, gz - 1.5), gua, Color3.fromRGB(9, 8, 14))
	gelap.CastShadow = false
	for _, sisi in { -1, 1 } do
		balok("Tiang", "Kit_wood", Vector3.new(0.7, 6.2, 0.7), Vector3.new(gx + sisi * 2.9, 3.1, gz + 3.2), gua, KAYU)
	end
	balok("Palang", "Kit_wood", Vector3.new(7.4, 0.8, 0.9), Vector3.new(gx, 6.5, gz + 3.2), gua, KAYU)
	local pintuGua = balok("PintuGua", nil, Vector3.new(5, 6, 2), Vector3.new(gx, 3, gz + 1), gua)
	pintuGua.Transparency, pintuGua.CanCollide, pintuGua.CastShadow = 1, false, false
	taruh("LampuJalan", gx + 5.4, gz + 5.4, gua)
	taruh("Batu", gx - 5.6, gz + 4.6, gua, 1.3)
	taruh("Batu", gx + 11, gz + 4.2, gua, 1.6)
	taruh("Kotak", gx + 7.6, gz + 5, gua)
	-- Pohon dan semak di atas tebing supaya tidak kelihatan seperti kotak
	for _, t in { { "Oak", -15, -5, 11, 1 }, { "Pinus", -9, -3, 11, 0.9 }, { "Semak", -5.4, 0.6, 11, 0.9 }, { "Semak", 6, 0.4, 9.4, 1 }, { "Oak", 10, -4, 9.4, 0.95 }, { "Pinus", 17, -3, 9.4, 1 }, { "Pinus", 2, -10, 15, 1 } } do
		local m = taruh(t[1], gx + t[2], gz + t[3], gua, t[5], 0, t[4])
		local c = m:FindFirstChild("Collider")
		if c then
			c:Destroy()
		end
	end

	-- Gerbang ke kota di depan
	local gerbang = folder("Gerbang", plot)
	for _, sisi in { -1, 1 } do
		balok("Tiang", "Kit_wood", Vector3.new(0.8, 4.6, 0.8), Vector3.new(sisi * 3.8, 2.3, DEPAN), gerbang, KAYU)
		taruh("Perdu", sisi * 6.4, DEPAN + 1.6, gerbang, 0.5)
	end
	taruh("Papan", -6.4, DEPAN - 1.6, gerbang)
	local keKota = balok("KeKota", nil, Vector3.new(7, 6, 2), Vector3.new(0, 3, DEPAN + 1), gerbang)
	keKota.Transparency, keKota.CanCollide, keKota.CastShadow = 1, false, false
	-- Tempat barang marketplace yang tidak laku dikembalikan (DESAIN.md bagian 4)
	taruh("Kotak", 7.4, DEPAN - 2, gerbang, 1.1).Name = "KotakKembalian"

	-- Rintangan: pohon, batu, dan semak yang harus dibersihkan. Makin jauh dari rumah makin rapat dan makin keras.
	local rintangan = folder("Rintangan", plot)
	local KOSONG = { -- x1, x2, z1, z2
		{ -18, 24, -34, 10 }, { -40, 2, 2, 25 }, { -5, 8, -6, DEPAN }, { -76, -40, -24, 21 }, { -46, 40, -7.5, -0.5 },
		{ 34, 77, -5, 40 }, { 30, 42, -56, 0 }, { 20, 60, BELAKANG, -40 }, { -10, 12, 36, DEPAN },
	}
	local function kosong(x: number, z: number): boolean
		for _, k in KOSONG do
			if x > k[1] and x < k[2] and z > k[3] and z < k[4] then
				return true
			end
		end
		return false
	end
	local jumlah = { pohon = 0, batu = 0, semak = 0 }
	for gridX = KIRI + 4, KANAN - 4, 4 do
		for gridZ = BELAKANG + 4, DEPAN - 4, 4 do
			local jauh = math.clamp((Vector3.new(gridX, 0, gridZ) - Vector3.new(0, 0, -4)).Magnitude / 85, 0, 1)
			local peluang = 0.1 + 0.34 * jauh
			-- Di dekat kamera lebih jarang, supaya tidak menutupi pemain.
			if gridZ > 26 then
				peluang *= 0.6
			end
			if not kosong(gridX, gridZ) and acak:NextNumber() < peluang then
				local x, z = gridX + acak:NextNumber(-0.8, 0.8), gridZ + acak:NextNumber(-0.8, 0.8)
				local lempar = acak:NextNumber()
				local tier = math.clamp(1 + math.floor(jauh * 3.2 + acak:NextNumber(-0.4, 0.4)), 1, 4)
				local m
				if lempar < 0.46 then
					m = taruh(if acak:NextNumber() < 0.6 then "Oak" else "Pinus", x, z, rintangan, acak:NextNumber(0.8, 1.05))
					m:SetAttribute("Jenis", "pohon")
					CollectionService:AddTag(m, "Menutupi")
					jumlah.pohon += 1
				elseif lempar < 0.8 then
					m = taruh("Batu", x, z, rintangan, 0.75 + tier * 0.17)
					m:SetAttribute("Jenis", "batu")
					jumlah.batu += 1
				else
					m = taruh("Semak", x, z, rintangan, acak:NextNumber(0.7, 0.95))
					m:SetAttribute("Jenis", "semak")
					tier = 1
					jumlah.semak += 1
				end
				m:SetAttribute("Tier", tier)
			end
		end
	end

	-- Rumput dan bunga kecil, cuma hiasan
	for _ = 1, 260 do
		local x, z = acak:NextNumber(KIRI, KANAN), acak:NextNumber(BELAKANG + 2, DEPAN + 14)
		local diLahan = x > -37 and x < -4 and z > 5 and z < 23
		local diAir = x > 38 and x < 74 and z > -1 and z < 28
		if not diLahan and not diAir and not diJalan(x, z) then
			local nama = if acak:NextNumber() < 0.72 then "Rumput" else "Bunga"
			taruh(nama, x, z, hiasan, acak:NextNumber(0.75, 1.1))
		end
	end

	-- Hutan di sekeliling, tidak bisa dimasuki
	local hutan = folder("Hutan", plot)
	local function pohonHutan(x: number, z: number, jauhnya: number)
		local nama = if acak:NextNumber() < 0.55 then "Oak" else "Pinus"
		local m = taruh(nama, x, z, hutan, acak:NextNumber(1.05, 1.35) + jauhnya * 0.12)
		local c = m:FindFirstChild("Collider")
		if c then
			c:Destroy()
		end
	end
	for baris = 0, 7 do
		for x = KIRI - 30, KANAN + 30, 7 do
			local z = BELAKANG - 5 - baris * 7.5 + acak:NextNumber(-1.6, 1.6)
			local px = x + (baris % 2) * 3.5 + acak:NextNumber(-1.4, 1.4)
			if not (px > gx - 21 and px < gx + 22 and z > gz - 17) then
				pohonHutan(px, z, baris)
			end
		end
		task.wait()
	end
	for kolom = 0, 3 do
		for z = BELAKANG, DEPAN + 6, 6 do
			for _, sisi in { -1, 1 } do
				local x = sisi * (KANAN + 4.5 + kolom * 7) + acak:NextNumber(-1.3, 1.3)
				pohonHutan(x, z + (kolom % 2) * 3 + acak:NextNumber(-1.2, 1.2), kolom)
			end
		end
	end
	for x = KIRI - 20, KANAN + 20, 5 do
		if math.abs(x) > 6 then
			taruh(if acak:NextNumber() < 0.5 then "Perdu" else "Pakis", x + acak:NextNumber(-1.5, 1.5), DEPAN + 8 + acak:NextNumber(-3, 3), hutan, acak:NextNumber(0.5, 0.8))
		end
	end

	-- Batas tak terlihat
	dinding(KIRI - 3, KIRI - 1, BELAKANG - 4, DEPAN + 4, "BatasKiri")
	dinding(KANAN + 1, KANAN + 3, BELAKANG - 4, DEPAN + 4, "BatasKanan")
	dinding(KIRI - 3, gx - 3, BELAKANG - 2, BELAKANG - 1, "BatasBelakang")
	dinding(gx + 3, KANAN + 3, BELAKANG - 2, BELAKANG - 1, "BatasBelakang")
	dinding(KIRI - 3, KANAN + 3, DEPAN + 3, DEPAN + 5, "BatasDepan")

	local muncul = Instance.new("SpawnLocation")
	muncul.Name = "TempatMuncul"
	muncul.Anchored, muncul.CanCollide, muncul.CastShadow = true, false, false
	muncul.Transparency = 1
	muncul.Size = Vector3.new(4, 1, 4)
	muncul.CFrame = CFrame.new(pintuX, 0.1, mukaZ + 5) * CFrame.Angles(0, math.rad(180), 0)
	muncul.Neutral = true
	muncul.Duration = 0
	muncul.Parent = plot
	plot.Parent = workspace

	-- Cahaya siang yang hangat
	Lighting.ClockTime = 14.5
	Lighting.GeographicLatitude = 41.7333
	Lighting.Brightness = 3
	Lighting.Ambient = Color3.fromRGB(128, 124, 126)
	Lighting.OutdoorAmbient = Color3.fromRGB(176, 172, 170)
	Lighting.ColorShift_Top = Color3.fromRGB(40, 28, 10)
	Lighting.EnvironmentDiffuseScale = 0.5
	Lighting.EnvironmentSpecularScale = 0.2
	Lighting.ExposureCompensation = 0.25
	Lighting.GlobalShadows = true
	Lighting.ShadowSoftness = 0.35
	local function efek(kelas: string, nama: string, isi: { [string]: any })
		local e = Lighting:FindFirstChild(nama) or Instance.new(kelas)
		e.Name = nama
		for k, v in isi do
			e[k] = v
		end
		e.Parent = Lighting
	end
	efek("BloomEffect", "Kilau", { Intensity = 0.35, Size = 28, Threshold = 1.1 })
	efek("ColorCorrectionEffect", "Warna", { Contrast = 0.08, Saturation = 0.12, TintColor = Color3.fromRGB(255, 249, 238) })

	local demo = ServerStorage:FindFirstChild("_Demo")
	if demo then
		demo:Destroy()
	end
	return ("pintu %.1f, %.1f | pohon %d batu %d semak %d | total instance %d"):format(pintuX, mukaZ, jumlah.pohon, jumlah.batu, jumlah.semak, #plot:GetDescendants())
end
