--!strict
-- Jual beli dengan NPC toko. Tokonya adalah part bertag "Toko" di map.
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage.Shared
local Bag = require(Shared.Bag)
local Config = require(Shared.Config).Shop
local Items = require(Shared.Items)
local Prices = require(Shared.Prices)
local Inventory = require(script.Parent.Inventory)
local Wallet = require(script.Parent.Wallet)

local MAX_AMOUNT = 9999
local REACH_SLACK = 4 -- kelonggaran karena posisi pemain di server sedikit terlambat

local Shop = {}
local byId: { [string]: Prices.Price } = {}

local function atShop(player: Player): boolean
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart") :: BasePart?
	if root then
		for _, shop in CollectionService:GetTagged("Toko") do
			if shop:IsA("BasePart") and (shop.Position - root.Position).Magnitude <= Config.Reach + REACH_SLACK then
				return true
			end
		end
	end
	return false
end

function Shop.start()
	for _, price in Prices do
		byId[price.id] = price
	end
	local notice = ReplicatedStorage:WaitForChild("Notice") :: RemoteEvent
	local event = Instance.new("RemoteEvent")
	event.Name = "Trade"
	event.OnServerEvent:Connect(function(player: Player, kind: any, id: any, amount: any)
		local price = typeof(id) == "string" and byId[id]
		if not price or typeof(amount) ~= "number" or amount % 1 ~= 0 or amount < 1 or amount > MAX_AMOUNT then
			return
		end
		if not atShop(player) then
			return
		end
		if kind == "Buy" and price.buy then
			local total = price.buy * amount
			if Wallet.get(player) < total then
				notice:FireClient(player, "Koinnya kurang")
			elseif Bag.room(player, id) < amount then
				notice:FireClient(player, "Tas penuh!")
			else
				Wallet.add(player, -total)
				Inventory.add(player, id, amount)
				notice:FireClient(player, `+{amount} {Items[id].name}`)
			end
		elseif kind == "Sell" and price.sell then
			if Inventory.take(player, id, amount) then
				Wallet.add(player, price.sell * amount)
				notice:FireClient(player, `+{price.sell * amount} koin`)
			end
		end
	end)
	event.Parent = ReplicatedStorage
end

return Shop
