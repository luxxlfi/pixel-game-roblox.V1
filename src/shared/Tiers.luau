--!strict
-- Tabel tier dari DESAIN.md bagian 10. Angka level masih perkiraan.

export type Tier = {
	name: string,
	minLevel: number,
}

local Tiers: { Tier } = {
	{ name = "Kayu", minLevel = 1 },
	{ name = "Tembaga", minLevel = 5 },
	{ name = "Besi", minLevel = 10 },
	{ name = "Baja", minLevel = 20 },
	{ name = "Emas", minLevel = 30 },
	{ name = "Berlian", minLevel = 45 },
	{ name = "Obsidian", minLevel = 60 },
	{ name = "Ghost Ore", minLevel = 80 },
}

return Tiers
