--!strict
-- Semua barang yang bisa masuk tas. Kuncinya dipakai di data pemain, jadi jangan diganti setelah game rilis.
export type Item = {
	name: string,
	stack: number, -- jumlah maksimal dalam satu kotak tas
	tool: string?, -- "Hoe" (cangkul) atau "Can" (penyiram)
	crop: string?, -- untuk bibit: tanaman yang tumbuh, lihat Crops
}

local Items: { [string]: Item } = {
	Cangkul = { name = "Cangkul Kayu", stack = 1, tool = "Hoe" },
	Penyiram = { name = "Penyiram Kayu", stack = 1, tool = "Can" },
	BibitWortel = { name = "Bibit Wortel", stack = 99, crop = "Wortel" },
	BibitKentang = { name = "Bibit Kentang", stack = 99, crop = "Kentang" },
	Wortel = { name = "Wortel", stack = 99 },
	Kentang = { name = "Kentang", stack = 99 },
}

return Items
