--!strict
-- Mencangkul, menanam, menyiram, dan memanen. Client hanya mengirim kotak tas dan petaknya, server yang memutuskan.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage.Shared
local Bag = require(Shared.Bag)
local Config = require(Shared.Config).Farming
local Crops = require(Shared.Crops)
local Field = require(Shared.Field)
local Items = require(Shared.Items)
local Inventory = require(script.Parent.Inventory)

local COOLDOWN = 0.15 -- jarak antar permintaan, dalam detik
local REACH_SLACK = 3 -- kelonggaran karena posisi pemain di server sedikit terlambat

local Farming = {}
local lastUse: { [Player]: number } = {}

local function near(player: Player, tile: BasePart): boolean
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart") :: BasePart?
	if not root then
		return false
	end
	local offset = (root.Position - tile.Position) * Vector3.new(1, 0, 1)
	return offset.Magnitude <= Config.Reach + REACH_SLACK
end

function Farming.start()
	local notice = Instance.new("RemoteEvent")
	notice.Name = "Notice"
	notice.Parent = ReplicatedStorage

	local actions: { [string]: (Player, number, string?, BasePart, Field.State) -> () } = {
		Till = function(_, _, _, tile)
			tile:SetAttribute("Dicangkul", true)
		end,
		Water = function(_, _, _, tile, state)
			local now = workspace:GetServerTimeNow()
			-- Pertumbuhan sampai sekarang dikunci dulu, baru sisanya dihitung dengan tanah basah.
			if state.crop then
				tile:SetAttribute("Tumbuh", state.growth)
				tile:SetAttribute("DihitungPada", now)
			end
			tile:SetAttribute("BasahSampai", now + Config.WetHours * 3600 / Field.SPEED)
		end,
		Plant = function(player, slot, itemId, tile)
			if Inventory.remove(player, slot, 1) then
				tile:SetAttribute("Tumbuh", 0)
				tile:SetAttribute("DihitungPada", workspace:GetServerTimeNow())
				tile:SetAttribute("Tanaman", Items[itemId :: string].crop)
			end
		end,
		Harvest = function(player, _, _, tile, state)
			local crop = Crops[state.crop :: string]
			if Bag.room(player, crop.product) < crop.yield then
				notice:FireClient(player, "Tas penuh!")
				return
			end
			for _, name in { "Tanaman", "Tumbuh", "DihitungPada" } do
				tile:SetAttribute(name, nil)
			end
			Inventory.add(player, crop.product, crop.yield)
			notice:FireClient(player, `+{crop.yield} {Items[crop.product].name}`)
		end,
	}

	local event = Instance.new("RemoteEvent")
	event.Name = "UseItem"
	event.OnServerEvent:Connect(function(player: Player, slot: any, tile: any)
		local now = os.clock()
		if now - (lastUse[player] or 0) < COOLDOWN then
			return
		end
		lastUse[player] = now
		if not Bag.valid(player, slot) or not Field.isTile(tile) or not near(player, tile) then
			return
		end
		local itemId = Bag.get(player, slot)
		local state = Field.read(tile)
		local action = Field.actionFor(itemId, state)
		if action then
			actions[action](player, slot, itemId, tile, state)
		end
	end)
	event.Parent = ReplicatedStorage

	Players.PlayerRemoving:Connect(function(player)
		lastUse[player] = nil
	end)
end

return Farming
