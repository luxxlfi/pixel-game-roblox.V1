--!strict
-- Mengubah isi tas pemain. Semua perubahan lewat sini, dan pemain hanya bisa meminta memindahkan kotak.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Bag = require(ReplicatedStorage.Shared.Bag)
local Items = require(ReplicatedStorage.Shared.Items)

-- Isi tas pemain baru. Sementara diberikan setiap masuk, karena data pemain belum disimpan.
local STARTER = { { "Cangkul", 1 }, { "Penyiram", 1 }, { "BibitWortel", 20 }, { "BibitKentang", 10 } }

local Inventory = {}

local function put(player: Player, slot: number, id: string?, count: number)
	player:SetAttribute(Bag.key(slot), if id and count > 0 then id .. ":" .. count else nil)
end

-- Menambah barang ke tumpukan yang sudah ada, lalu ke kotak kosong. Mengembalikan sisa yang tidak muat.
function Inventory.add(player: Player, id: string, amount: number): number
	local stack = Items[id].stack
	for _, fillEmpty in { false, true } do
		for slot = 1, Bag.size(player) do
			local have, count = Bag.get(player, slot)
			local fits = if fillEmpty then have == nil else have == id and count < stack
			if amount > 0 and fits then
				local moved = math.min(amount, stack - count)
				put(player, slot, id, count + moved)
				amount -= moved
			end
		end
	end
	return amount
end

function Inventory.remove(player: Player, slot: number, amount: number): boolean
	local id, count = Bag.get(player, slot)
	if not id or count < amount then
		return false
	end
	put(player, slot, id, count - amount)
	return true
end

-- Mengambil barang dari kotak mana saja, mulai dari yang paling belakang.
function Inventory.take(player: Player, id: string, amount: number): boolean
	if Bag.count(player, id) < amount then
		return false
	end
	for slot = Bag.size(player), 1, -1 do
		local have, count = Bag.get(player, slot)
		if have == id and amount > 0 then
			local taken = math.min(count, amount)
			put(player, slot, id, count - taken)
			amount -= taken
		end
	end
	return true
end

-- Memindahkan isi kotak. Barang yang sama digabung, selain itu ditukar.
local function move(player: Player, from: any, to: any)
	if not Bag.valid(player, from) or not Bag.valid(player, to) or from == to then
		return
	end
	local id, count = Bag.get(player, from)
	local otherId, otherCount = Bag.get(player, to)
	if not id then
		return
	end
	if id == otherId and otherCount < Items[id].stack then
		local moved = math.min(count, Items[id].stack - otherCount)
		put(player, to, id, otherCount + moved)
		put(player, from, id, count - moved)
	else
		put(player, to, id, count)
		put(player, from, otherId, otherCount)
	end
end

function Inventory.start()
	local event = Instance.new("RemoteEvent")
	event.Name = "MoveItem"
	event.OnServerEvent:Connect(move)
	event.Parent = ReplicatedStorage
	local function welcome(player: Player)
		player:SetAttribute(Bag.CAPACITY, Bag.START)
		for _, entry in STARTER do
			Inventory.add(player, entry[1] :: string, entry[2] :: number)
		end
	end
	Players.PlayerAdded:Connect(welcome)
	for _, player in Players:GetPlayers() do
		welcome(player)
	end
end

return Inventory
