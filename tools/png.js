// Baca dan tulis PNG 8-bit tanpa library tambahan.
const fs = require("fs");
const zlib = require("zlib");

const CHANNELS = { 0: 1, 2: 3, 3: 1, 4: 2, 6: 4 };

function paeth(a, b, c) {
	const p = a + b - c;
	const pa = Math.abs(p - a);
	const pb = Math.abs(p - b);
	const pc = Math.abs(p - c);
	return pa <= pb && pa <= pc ? a : pb <= pc ? b : c;
}

// Hasil: { w, h, data } dengan data RGBA.
function read(file) {
	const buf = fs.readFileSync(file);
	if (buf.toString("latin1", 1, 4) !== "PNG") throw new Error(`${file} bukan PNG asli`);
	let w, h, depth, type, interlace, palette, alpha;
	const idat = [];
	for (let p = 8; p < buf.length; ) {
		const len = buf.readUInt32BE(p);
		const name = buf.toString("latin1", p + 4, p + 8);
		const d = buf.subarray(p + 8, p + 8 + len);
		if (name === "IHDR") {
			w = d.readUInt32BE(0);
			h = d.readUInt32BE(4);
			[depth, type, interlace] = [d[8], d[9], d[12]];
		} else if (name === "PLTE") palette = d;
		else if (name === "tRNS") alpha = d;
		else if (name === "IDAT") idat.push(d);
		p += 12 + len;
	}
	if (interlace) throw new Error(`${file}: PNG interlace belum didukung`);
	if (depth !== 8 && type !== 3) throw new Error(`${file}: kedalaman ${depth}-bit belum didukung`);

	const ch = CHANNELS[type];
	const bpp = Math.max(1, (ch * depth) >> 3);
	const stride = Math.ceil((w * ch * depth) / 8);
	const raw = zlib.inflateSync(Buffer.concat(idat));
	const out = Buffer.alloc(stride * h);
	for (let y = 0; y < h; y++) {
		const filter = raw[y * (stride + 1)];
		for (let x = 0; x < stride; x++) {
			const a = x >= bpp ? out[y * stride + x - bpp] : 0;
			const b = y ? out[(y - 1) * stride + x] : 0;
			const c = x >= bpp && y ? out[(y - 1) * stride + x - bpp] : 0;
			const add = [0, a, b, (a + b) >> 1, paeth(a, b, c)][filter];
			out[y * stride + x] = raw[y * (stride + 1) + 1 + x] + add;
		}
	}

	const data = Buffer.alloc(w * h * 4);
	for (let y = 0; y < h; y++) {
		for (let x = 0; x < w; x++) {
			const o = (y * w + x) * 4;
			let px;
			if (type === 3) {
				const bit = x * depth;
				const i = (out[y * stride + (bit >> 3)] >> (8 - depth - (bit % 8))) & ((1 << depth) - 1);
				px = [palette[i * 3], palette[i * 3 + 1], palette[i * 3 + 2], alpha && i < alpha.length ? alpha[i] : 255];
			} else {
				const i = y * stride + x * ch;
				if (ch >= 3) px = [out[i], out[i + 1], out[i + 2], ch === 4 ? out[i + 3] : 255];
				else px = [out[i], out[i], out[i], ch === 2 ? out[i + 1] : 255];
			}
			data.set(px, o);
		}
	}
	return { w, h, data };
}

function chunk(name, d) {
	const body = Buffer.concat([Buffer.from(name, "latin1"), d]);
	const out = Buffer.alloc(body.length + 8);
	out.writeUInt32BE(d.length, 0);
	body.copy(out, 4);
	out.writeUInt32BE(zlib.crc32(body) >>> 0, body.length + 4);
	return out;
}

function write(file, { w, h, data }) {
	const head = Buffer.alloc(13);
	head.writeUInt32BE(w, 0);
	head.writeUInt32BE(h, 4);
	head.set([8, 6, 0, 0, 0], 8);
	const raw = Buffer.alloc((w * 4 + 1) * h);
	for (let y = 0; y < h; y++) data.copy(raw, y * (w * 4 + 1) + 1, y * w * 4, (y + 1) * w * 4);
	fs.writeFileSync(
		file,
		Buffer.concat([
			Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]),
			chunk("IHDR", head),
			chunk("IDAT", zlib.deflateSync(raw, { level: 9 })),
			chunk("IEND", Buffer.alloc(0)),
		])
	);
}

const blank = (w, h) => ({ w, h, data: Buffer.alloc(w * h * 4) });

module.exports = { read, write, blank };
