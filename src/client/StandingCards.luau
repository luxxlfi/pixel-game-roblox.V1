--!strict
-- Membetulkan urutan gambar pohon, batu, dan semak terhadap pemain.
-- Roblox mengurutkan gambar tembus pandang dari titik tengah part. Titik tengah pohon ada di atas, jadi pohon
-- dianggap lebih dekat ke kamera dan menutupi pemain yang berdiri di depannya.
-- Di sini kartu dipanjangkan ke bawah tanah sampai titik tengahnya pas di kaki. Gambarnya tetap di setengah atas.
-- Hanya terjadi di client saat main, jadi map di Studio tetap berisi kartu biasa.
local StandingCards = {}

local MIN_HEIGHT = 1.9 -- kartu yang lebih pendek urutannya sudah benar
local MAX_THICKNESS = 0.12
local HEIGHT = "TinggiKartu" -- tinggi asli kartu, disimpan supaya tidak dipanjangkan dua kali

local function stand(decal: Instance)
	local card = decal.Parent
	if not decal:IsA("Decal") or decal.Face ~= Enum.NormalId.Front or not card or not card:IsA("BasePart") then
		return
	end
	if card.Transparency < 1 or card.Size.Z > MAX_THICKNESS or card:GetAttribute(HEIGHT) then
		return
	end
	local height = card.Size.Y
	if height < MIN_HEIGHT then
		return
	end
	card:SetAttribute(HEIGHT, height)
	card.CFrame *= CFrame.new(0, -height / 2, 0)
	card.Size = Vector3.new(card.Size.X, height * 2, card.Size.Z)
	decal.UVScale = Vector2.new(1, 2)
end

function StandingCards.start()
	workspace.DescendantAdded:Connect(stand)
	for _, item in workspace:GetDescendants() do
		stand(item)
	end
end

return StandingCards
