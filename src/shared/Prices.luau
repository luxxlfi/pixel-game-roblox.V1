--!strict
-- Harga di toko NPC. buy = pemain membeli dari NPC, sell = pemain menjual ke NPC.
-- Aturannya: NPC menjual mahal dan membeli murah, supaya marketplace antar pemain lebih menarik.
export type Price = { id: string, buy: number?, sell: number? }

local Prices: { Price } = {
	{ id = "BibitWortel", buy = 5, sell = 2 },
	{ id = "BibitKentang", buy = 12, sell = 5 },
	{ id = "Wortel", buy = 20, sell = 10 },
	{ id = "Kentang", buy = 28, sell = 14 },
}

return Prices
