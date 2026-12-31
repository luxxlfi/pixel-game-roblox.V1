--!strict
-- Data tanaman. Waktu dihitung kalau tanahnya selalu basah. Angkanya masih perkiraan.
export type Crop = {
	minutes: number, -- dari tanam sampai panen
	product: string, -- barang hasil panen, lihat Items
	yield: number, -- jumlah hasil sekali panen
}

local Crops: { [string]: Crop } = {
	Wortel = { minutes = 5, product = "Wortel", yield = 2 },
	Kentang = { minutes = 15, product = "Kentang", yield = 3 },
}

return Crops
