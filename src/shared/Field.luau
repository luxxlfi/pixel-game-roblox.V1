--!strict
-- Keadaan petak lahan, dipakai server untuk memutuskan dan client untuk menggambar.
-- Datanya atribut di part petak: Dicangkul, Tanaman, Tumbuh (0 sampai 1), DihitungPada, dan BasahSampai.
-- Pertumbuhan dihitung dari selisih waktu, jadi tetap jalan walaupun tidak ada pemain di plot.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config).Farming
local Crops = require(ReplicatedStorage.Shared.Crops)
local Items = require(ReplicatedStorage.Shared.Items)

export type State = { tilled: boolean, wet: boolean, crop: string?, growth: number }

local Field = {
	STAGES = 4,
	SPEED = if RunService:IsStudio() then Config.StudioSpeed else 1,
}

function Field.folder(): Instance?
	local plot = workspace:FindFirstChild("Plot")
	return plot and plot:FindFirstChild("Lahan")
end

function Field.isTile(item: any): boolean
	return typeof(item) == "Instance" and item:IsA("BasePart") and item.Parent ~= nil and item.Parent == Field.folder()
end

function Field.read(tile: BasePart): State
	local now = workspace:GetServerTimeNow()
	local wetUntil = (tile:GetAttribute("BasahSampai") :: number?) or 0
	local crop = tile:GetAttribute("Tanaman") :: string?
	local growth = 0
	if crop and Crops[crop] then
		local since = (tile:GetAttribute("DihitungPada") :: number?) or now
		local elapsed = math.max(0, now - since)
		local wet = math.clamp(wetUntil - since, 0, elapsed)
		local seconds = (wet + (elapsed - wet) / Config.DryPenalty) * Field.SPEED
		growth = math.min(1, ((tile:GetAttribute("Tumbuh") :: number?) or 0) + seconds / (Crops[crop].minutes * 60))
	end
	return { tilled = tile:GetAttribute("Dicangkul") == true, wet = wetUntil > now, crop = crop, growth = growth }
end

-- Tahap gambar: 1 bibit, 2 kecil, 3 besar, 4 matang.
function Field.stage(growth: number): number
	return if growth >= 1 then Field.STAGES else 1 + math.floor(growth * (Field.STAGES - 1))
end

-- Apa yang terjadi kalau barang ini dipakai di petak ini. Tanaman matang selalu bisa dipanen dengan barang apa saja.
function Field.actionFor(itemId: string?, state: State): string?
	if state.crop and state.growth >= 1 then
		return "Harvest"
	end
	local item = itemId and Items[itemId]
	if not item then
		return nil
	elseif item.tool == "Hoe" and not state.tilled then
		return "Till"
	elseif item.tool == "Can" and state.tilled and not state.wet then
		return "Water"
	elseif item.crop and state.tilled and not state.crop then
		return "Plant"
	end
	return nil
end

return Field
