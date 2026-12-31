--!strict
-- Uang pemain, disimpan di atribut Uang supaya bisa ditampilkan client.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config).Shop

local Wallet = {}

function Wallet.get(player: Player): number
	return (player:GetAttribute("Uang") :: number?) or 0
end

function Wallet.add(player: Player, amount: number)
	player:SetAttribute("Uang", Wallet.get(player) + amount)
end

function Wallet.start()
	local function welcome(player: Player)
		player:SetAttribute("Uang", Config.StartMoney)
	end
	Players.PlayerAdded:Connect(welcome)
	for _, player in Players:GetPlayers() do
		welcome(player)
	end
end

return Wallet
