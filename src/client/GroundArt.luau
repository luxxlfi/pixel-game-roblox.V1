--!strict
-- Corak tanah lahan, 8 piksel per stud. Bahannya petak 32x32 dari paket honeybell-seaside-farm (lihat bahan/honeybell).
-- Rumput dan jalan memakai material Kit_grass dan Kit_path, jadi tidak digambar di sini.
-- Setiap digit hex berisi beberapa piksel, dan setiap piksel menunjuk ke salah satu warna di daftar.
local TILE = 32

export type Pattern = { colors: { number }, cells: { number } }

local function rgb(r: number, g: number, b: number): number
	return bit32.bor(r, bit32.lshift(g, 8), bit32.lshift(b, 16), 0xFF000000)
end

local function pattern(bits: number, colors: { number }, hex: string): Pattern
	local cells = {}
	for digit in string.gmatch(hex, "%x") do
		local value = tonumber(digit, 16) :: number
		for shift = 4 - bits, 0, -bits do
			table.insert(cells, bit32.extract(value, shift, bits))
		end
	end
	assert(#cells == TILE * TILE, `Corak tanah tidak lengkap: {#cells} piksel`)
	return { colors = colors, cells = cells }
end

local DIRT = pattern(2, { rgb(178, 107, 50), rgb(166, 97, 42), rgb(150, 86, 36), rgb(126, 72, 30) }, [[
80000005c08000000501556a5550800004155aab550014000005aaaa9000105c
00006659554000000014554555544541142060007956695105101040155aaa94
54514544056aaea5a95a95001aaaa96abaaaa9556aaa555aaaaaaaaaaaaa111a
a956aaaaaaa5100455546aaaa940500000000aaa001054806010000400000000
a99500008000401aa55080000400556aa500000004006aaa9040105c0001aaaa
49400000000066a815544541001455443956694000206400055aaa9005101040
056aaea5545145441aaaa956a95a95006aa95555baaaa955aaa9101956aaaaaa
aaa510045956a9aaa940500015546aaa121054c000000aaa0000040010100004]])

local TILLED = pattern(2, { rgb(140, 70, 20), rgb(162, 83, 22), rgb(104, 71, 18), rgb(158, 94, 48) }, [[
40154015015500550000000000000000aaaaaaaaaaaaaaaaaa82a8a2282a0aa2
15540000000000155555000a0041115555555155454c55550001555555510405
0000055555520000228000045002802aaa2a0a0000002aa0000a2aaaaaaa2895
570018a88a2ae005545155555146c55547155575555505410015554555555540
5155005540154055550000000000001502aaaaaaaaaaaa80082a0aa2aa82a8a0
a80014151554002aa841155555554002414c5555555551555550040100014555
55520000000001554002802a2280000020082aa0aa2a8a00aaaa2a80200a02aa
8a2ae000430018205146c5555551555555550555571555755555555554555545]])

local GroundArt = {
	TILE = TILE,
	TILLED = TILLED,
	WET = { colors = { rgb(84, 41, 31), rgb(97, 48, 33), rgb(62, 41, 29), rgb(95, 55, 58) }, cells = TILLED.cells } :: Pattern,
	-- Cahaya map membuat gambar terlalu terang, jadi warnanya diredupkan dengan angka ini.
	SOIL_TINT = Color3.new(0.6, 0.61, 0.68),
	DIRT_EDGE = rgb(92, 56, 24),
	TILLED_EDGE = rgb(104, 64, 24),
	WET_EDGE = rgb(62, 37, 35),
}

local function noise(a: number, b: number): number
	local value = math.sin(a * 127.1 + b * 311.7) * 43758.5453
	return value - math.floor(value)
end

function GroundArt.pick(from: Pattern, x: number, y: number): number
	return from.colors[from.cells[y % TILE * TILE + x % TILE + 1] + 1]
end

-- Tanah polos. Sebagian petak dibalik kiri kanan secara acak supaya pengulangannya tidak kelihatan.
function GroundArt.dirt(x: number, y: number): number
	local flip = noise(x // TILE + 1, y // TILE + 1) < 0.5
	return GroundArt.pick(DIRT, if flip then -1 - x else x, y)
end

-- Menggambar satu bagian gambar. Setiap piksel dibesarkan sebanyak scale supaya tetap tajam di dekat kamera.
function GroundArt.paint(image: EditableImage, left: number, top: number, width: number, height: number, scale: number, colorAt: (number, number) -> number)
	local stride = width * scale * 4
	local pixels = buffer.create(stride * height * scale)
	for y = 0, height - 1 do
		local row = y * scale * stride
		for x = 0, width - 1 do
			local color = colorAt(x, y)
			for copy = 0, scale - 1 do
				buffer.writeu32(pixels, row + (x * scale + copy) * 4, color)
			end
		end
		for copy = 1, scale - 1 do
			buffer.copy(pixels, row + copy * stride, pixels, row, stride)
		end
	end
	image:WritePixelsBuffer(Vector2.new(left, top) * scale, Vector2.new(width, height) * scale, pixels)
end

return GroundArt
