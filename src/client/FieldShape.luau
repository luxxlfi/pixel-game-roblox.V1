--!strict
-- Bentuk pinggir tanah yang bergerigi, supaya petak yang berdempetan jadi satu hamparan.
-- Petak hanya punya pinggir di sisi yang tidak bertetangga.
local GroundArt = require(script.Parent.GroundArt)

local TILE = GroundArt.TILE
local ROUND = 9 -- besar sudut yang membulat, dalam piksel
local NOTCH = 30 -- kuadrat jari-jari lekukan di sudut dalam

-- Kedalaman pinggir di setiap piksel, diukur dari petak pinggir aslinya lalu ditipiskan.
local EDGES: { [string]: string } = {
	north = "54444334435554433455666654444445",
	east = "55555555544443333345563665555455",
	south = "54445555555655555544333344444445",
	west = "55555555554444444444444445555555",
}

export type Shape = { [number]: number } -- 0 di luar, 1 garis pinggir, 2 di dalam
export type Has = (number, number) -> boolean

local DEPTHS: { [string]: { number } } = {}
for side, digits in EDGES do
	local depths = {}
	for digit in string.gmatch(digits, "%d") do
		table.insert(depths, tonumber(digit) :: number)
	end
	assert(#depths == TILE, `Pinggir {side} tidak lengkap`)
	DEPTHS[side] = depths
end

local NEIGHBORS = {
	{ 0, -1 }, { 1, 0 }, { 0, 1 }, { -1, 0 },
	{ 1, -1 }, { 1, 1 }, { -1, 1 }, { -1, -1 },
}

local FieldShape = { NEIGHBORS = NEIGHBORS }
local cache: { [number]: Shape } = {}

local function build(near: { boolean }): Shape
	local north, east, south, west = near[1], near[2], near[3], near[4]
	local corners = {
		{ north, east, near[5], true, false },
		{ south, east, near[6], true, true },
		{ south, west, near[7], false, true },
		{ north, west, near[8], false, false },
	}
	local function inside(x: number, y: number): boolean
		if x < 0 then
			return west
		elseif x >= TILE then
			return east
		elseif y < 0 then
			return north
		elseif y >= TILE then
			return south
		end
		local right, bottom = TILE - 1 - x, TILE - 1 - y
		if
			(not north and y < DEPTHS.north[x + 1])
			or (not south and bottom < DEPTHS.south[x + 1])
			or (not west and x < DEPTHS.west[y + 1])
			or (not east and right < DEPTHS.east[y + 1])
		then
			return false
		end
		for _, corner in corners do
			local a, b, diagonal, atRight, atBottom = table.unpack(corner)
			local u = if atRight then right else x
			local v = if atBottom then bottom else y
			if not a and not b then
				if u < ROUND and v < ROUND and (ROUND - u) ^ 2 + (ROUND - v) ^ 2 > ROUND * ROUND * 0.85 then
					return false
				end
			elseif a and b and not diagonal and u * u + v * v < NOTCH then
				return false
			end
		end
		return true
	end
	local shape: Shape = table.create(TILE * TILE, 0)
	for y = 0, TILE - 1 do
		for x = 0, TILE - 1 do
			if inside(x, y) then
				local full = inside(x - 1, y) and inside(x + 1, y) and inside(x, y - 1) and inside(x, y + 1)
				shape[y * TILE + x + 1] = if full then 2 else 1
			end
		end
	end
	return shape
end

-- has(kolom, baris) menjawab apakah tetangga di arah itu ikut nyambung.
function FieldShape.get(has: Has): Shape
	local near, key = {}, 0
	for index, step in NEIGHBORS do
		near[index] = has(step[1], step[2])
		key = key * 2 + (if near[index] then 1 else 0)
	end
	local shape = cache[key]
	if not shape then
		shape = build(near)
		cache[key] = shape
	end
	return shape
end

return FieldShape
