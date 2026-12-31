--!strict
-- Isi tas disimpan sebagai atribut di Player: Tas1, Tas2, dan seterusnya, isinya "Barang:jumlah".
-- Kotak pertama adalah hotbar, sisanya ada di panel tas. Banyaknya kotak tas ada di atribut KotakTas, jadi bisa di-upgrade.
-- Hanya server yang mengubahnya (lihat server/Inventory). Client cukup membaca.
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Items = require(ReplicatedStorage.Shared.Items)

local Bag = {
	HOTBAR = 5, -- kotak yang selalu terlihat di bawah layar
	START = 10, -- kotak tas pemain baru
	MAX = 30, -- kotak tas setelah semua upgrade
	CAPACITY = "KotakTas",
}

function Bag.key(slot: number): string
	return "Tas" .. slot
end

-- Semua kotak milik pemain, termasuk hotbar.
function Bag.size(player: Player): number
	local extra = player:GetAttribute(Bag.CAPACITY) :: number?
	return Bag.HOTBAR + math.clamp(extra or Bag.START, 0, Bag.MAX)
end

function Bag.valid(player: Player, slot: any): boolean
	return typeof(slot) == "number" and slot % 1 == 0 and slot >= 1 and slot <= Bag.size(player)
end

function Bag.get(player: Player, slot: number): (string?, number)
	local value = player:GetAttribute(Bag.key(slot))
	if typeof(value) ~= "string" then
		return nil, 0
	end
	local id, count = value:match("^(%w+):(%d+)$")
	return id, tonumber(count) or 0
end

-- Berapa banyak barang ini yang dimiliki.
function Bag.count(player: Player, id: string): number
	local total = 0
	for slot = 1, Bag.size(player) do
		local have, count = Bag.get(player, slot)
		if have == id then
			total += count
		end
	end
	return total
end

-- Berapa banyak barang ini yang masih muat.
function Bag.room(player: Player, id: string): number
	local room = 0
	for slot = 1, Bag.size(player) do
		local have, count = Bag.get(player, slot)
		if not have or have == id then
			room += Items[id].stack - count
		end
	end
	return room
end

return Bag
