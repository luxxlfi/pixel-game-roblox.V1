// Memotong gambar NPC dari AI menjadi sprite piksel asli.
// Pakai: node tools/potong-npc.js <gambar.png> <folder hasil> <nama> [tinggi piksel]
// Gambar harus berlatar magenta dan berisi 3 tampilan: depan, belakang, samping kiri.
const fs = require("fs");
const path = require("path");
const png = require("./png");

const VIEWS = ["depan", "belakang", "samping"];

const isMagenta = (r, g, b) => r > 130 && b > 130 && g < Math.min(r, b) * 0.55 && Math.abs(r - b) < 90;

// Mencari ukuran satu kotak piksel dan posisi awal grid pada satu sumbu.
function findGrid(img, horizontal) {
	const n = horizontal ? img.w : img.h;
	const m = horizontal ? img.h : img.w;
	const edge = new Float64Array(n);
	for (let i = 1; i < n; i++) {
		for (let j = 0; j < m; j++) {
			const a = (horizontal ? j * img.w + i : i * img.w + j) * 4;
			const b = a - (horizontal ? 4 : img.w * 4);
			for (let c = 0; c < 3; c++) edge[i] += Math.abs(img.data[a + c] - img.data[b + c]);
		}
	}
	const total = edge.reduce((s, v) => s + v, 0);
	const test = (p) => {
		let re = 0;
		let im = 0;
		for (let i = 1; i < n; i++) {
			const angle = (2 * Math.PI * i) / p;
			re += edge[i] * Math.cos(angle);
			im += edge[i] * Math.sin(angle);
		}
		return { size: p, strength: Math.hypot(re, im) / total, start: ((Math.atan2(im, re) / (2 * Math.PI)) * p + p) % p };
	};
	let best = { strength: 0 };
	for (let p = 3; p <= 24; p += 0.01) {
		const t = test(p);
		if (t.strength > best.strength) best = t;
	}
	for (let p = best.size - 0.02; p <= best.size + 0.02; p += 0.0005) {
		const t = test(p);
		if (t.strength > best.strength) best = t;
	}
	return best;
}

const median = (list) => list.sort((a, b) => a - b)[list.length >> 1];

// Satu kotak piksel di gambar AI menjadi satu piksel asli.
function toPixels(img, gx, gy) {
	const w = Math.floor((img.w - gx.start) / gx.size);
	const h = Math.floor((img.h - gy.start) / gy.size);
	const out = png.blank(w, h);
	for (let y = 0; y < h; y++) {
		for (let x = 0; x < w; x++) {
			const rgb = [[], [], []];
			for (let sy = 0.25; sy <= 0.75; sy += 0.125) {
				for (let sx = 0.25; sx <= 0.75; sx += 0.125) {
					const px = Math.floor(gx.start + (x + sx) * gx.size);
					const py = Math.floor(gy.start + (y + sy) * gy.size);
					const i = (py * img.w + px) * 4;
					for (let c = 0; c < 3; c++) rgb[c].push(img.data[i + c]);
				}
			}
			const [r, g, b] = rgb.map(median);
			if (!isMagenta(r, g, b)) out.data.set([r, g, b, 255], (y * w + x) * 4);
		}
	}
	return out;
}

// Membuang sisa warna magenta di piksel pinggir.
function cleanEdge(img) {
	const solid = (x, y) => x >= 0 && y >= 0 && x < img.w && y < img.h && img.data[(y * img.w + x) * 4 + 3] > 0;
	for (let y = 0; y < img.h; y++) {
		for (let x = 0; x < img.w; x++) {
			if (!solid(x, y)) continue;
			let edge = false;
			for (let dy = -1; dy <= 1; dy++) for (let dx = -1; dx <= 1; dx++) if (!solid(x + dx, y + dy)) edge = true;
			if (!edge) continue;
			const i = (y * img.w + x) * 4;
			const spill = Math.min(img.data[i], img.data[i + 2]) - img.data[i + 1];
			if (spill > 12) {
				img.data[i] -= spill;
				img.data[i + 2] -= spill;
			}
		}
	}
	return img;
}

function split(img) {
	const filled = [];
	for (let x = 0; x < img.w; x++) {
		let n = 0;
		for (let y = 0; y < img.h; y++) if (img.data[(y * img.w + x) * 4 + 3]) n++;
		filled.push(n > 0);
	}
	const parts = [];
	for (let x = 0, from = -1; x <= img.w; x++) {
		if (filled[x] && from < 0) from = x;
		if (!filled[x] && from >= 0) {
			if (x - from > 5) parts.push([from, x]);
			from = -1;
		}
	}
	return parts.map(([x0, x1]) => {
		let y0 = img.h;
		let y1 = 0;
		for (let y = 0; y < img.h; y++)
			for (let x = x0; x < x1; x++)
				if (img.data[(y * img.w + x) * 4 + 3]) {
					y0 = Math.min(y0, y);
					y1 = Math.max(y1, y + 1);
				}
		const out = png.blank(x1 - x0, y1 - y0);
		for (let y = y0; y < y1; y++) img.data.copy(out.data, (y - y0) * out.w * 4, (y * img.w + x0) * 4, (y * img.w + x1) * 4);
		return out;
	});
}

// Mengecilkan sprite. Warna yang paling banyak di tiap kotak yang dipakai, supaya tidak buram.
function shrink(img, height) {
	const k = img.h / height;
	const out = png.blank(Math.max(1, Math.round(img.w / k)), height);
	for (let y = 0; y < out.h; y++) {
		for (let x = 0; x < out.w; x++) {
			const groups = [];
			let empty = 0;
			let all = 0;
			for (let sy = Math.floor(y * k); sy < Math.min(img.h, Math.ceil((y + 1) * k)); sy++) {
				for (let sx = Math.floor(x * k); sx < Math.min(img.w, Math.ceil((x + 1) * k)); sx++) {
					const weight =
						(Math.min(sx + 1, (x + 1) * k) - Math.max(sx, x * k)) * (Math.min(sy + 1, (y + 1) * k) - Math.max(sy, y * k));
					if (weight <= 0) continue;
					all += weight;
					const i = (sy * img.w + sx) * 4;
					if (!img.data[i + 3]) {
						empty += weight;
						continue;
					}
					const c = [img.data[i], img.data[i + 1], img.data[i + 2]];
					const g = groups.find((q) => Math.abs(q.c[0] - c[0]) + Math.abs(q.c[1] - c[1]) + Math.abs(q.c[2] - c[2]) < 48);
					if (g) g.n += weight;
					else groups.push({ c, n: weight });
				}
			}
			if (!all || empty > all / 2) continue;
			groups.sort((a, b) => b.n - a.n);
			out.data.set([...groups[0].c, 255], (y * out.w + x) * 4);
		}
	}
	return out;
}

// Untuk gambar yang ukuran kotak pikselnya tidak rata.
// Batas kotak ditempelkan ke garis warna terdekat, lalu diambil warna yang paling banyak.
const NORMAL_HEIGHT = 122;
const MIN_NEATNESS = 0.25;

// Jumlah kotak dikunci, supaya tinggi semua tampilan tetap sama.
function cutLines(edge, size) {
	const n = edge.length;
	const count = Math.max(1, Math.round(n / size));
	const lo = Math.max(2, Math.floor(size * 0.65));
	const hi = Math.ceil(size * 1.4);
	const mean = edge.reduce((s, v) => s + v, 0) / n || 1;
	const from = [];
	let prev = new Float64Array(n + 1).fill(-Infinity);
	prev[0] = 0;
	for (let k = 1; k <= count; k++) {
		const next = new Float64Array(n + 1).fill(-Infinity);
		const back = new Int32Array(n + 1);
		for (let i = lo; i <= n; i++) {
			const gain = i < n ? Math.min(4, edge[i] / mean) : 0;
			for (let step = lo; step <= hi && step <= i; step++) {
				const off = (step - size) / size;
				const v = prev[i - step] + gain - 12 * off * off;
				if (v > next[i]) {
					next[i] = v;
					back[i] = i - step;
				}
			}
		}
		from.push(back);
		prev = next;
	}
	const lines = [n];
	for (let k = count - 1; k >= 0; k--) lines.unshift(from[k][lines[0]]);
	return lines;
}

function rebuild(img) {
	const solid = png.blank(img.w, img.h);
	for (let i = 0; i < img.data.length; i += 4) {
		const [r, g, b] = [img.data[i], img.data[i + 1], img.data[i + 2]];
		if (!isMagenta(r, g, b)) solid.data.set([r, g, b, 255], i);
	}
	const figures = split(solid).filter((f) => f.h > img.h / 3);
	const size = Math.max(...figures.map((f) => f.h)) / NORMAL_HEIGHT;
	return figures.map((f) => {
		const ex = new Float64Array(f.w);
		const ey = new Float64Array(f.h);
		for (let y = 1; y < f.h; y++) {
			for (let x = 1; x < f.w; x++) {
				const i = (y * f.w + x) * 4;
				for (let c = 0; c < 4; c++) {
					ex[x] += Math.abs(f.data[i + c] - f.data[i + c - 4]);
					ey[y] += Math.abs(f.data[i + c] - f.data[i + c - f.w * 4]);
				}
			}
		}
		const lx = cutLines(ex, size);
		const ly = cutLines(ey, size);
		const out = png.blank(lx.length - 1, ly.length - 1);
		for (let y = 0; y < out.h; y++) {
			for (let x = 0; x < out.w; x++) {
				const groups = [];
				let empty = 0;
				let all = 0;
				for (let sy = ly[y]; sy < ly[y + 1]; sy++) {
					for (let sx = lx[x]; sx < lx[x + 1]; sx++) {
						const rim = sy === ly[y] || sy === ly[y + 1] - 1 || sx === lx[x] || sx === lx[x + 1] - 1;
						const weight = rim ? 0.4 : 1;
						const i = (sy * f.w + sx) * 4;
						all += weight;
						if (!f.data[i + 3]) {
							empty += weight;
							continue;
						}
						const c = [f.data[i], f.data[i + 1], f.data[i + 2]];
						const g = groups.find((q) => Math.abs(q.c[0] - c[0]) + Math.abs(q.c[1] - c[1]) + Math.abs(q.c[2] - c[2]) < 60);
						if (g) {
							g.n += weight;
							for (let k = 0; k < 3; k++) g.sum[k] += c[k] * weight;
						} else groups.push({ c, n: weight, sum: c.map((v) => v * weight) });
					}
				}
				if (empty > all / 2) continue;
				groups.sort((a, b) => b.n - a.n);
				out.data.set([...groups[0].sum.map((v) => Math.round(v / groups[0].n)), 255], (y * out.w + x) * 4);
			}
		}
		return cleanEdge(out);
	});
}

function process(file) {
	const img = png.read(file);
	const gx = findGrid(img, true);
	const gy = findGrid(img, false);
	const neat = Math.min(gx.strength, gy.strength) >= MIN_NEATNESS;
	return { gx, gy, neat, views: neat ? split(cleanEdge(toPixels(img, gx, gy))) : rebuild(img) };
}

module.exports = { process, shrink };

if (require.main === module) {
	const [file, dir, name, height] = globalThis.process.argv.slice(2);
	const { gx, gy, neat, views } = process(file);
	console.log(`kotak piksel ${gx.size.toFixed(2)} x ${gy.size.toFixed(2)}, kerapian ${gx.strength.toFixed(2)} dan ${gy.strength.toFixed(2)}`);
	if (!neat) console.log("Kotak piksel tidak rata, grid disusun ulang. Cek hasilnya dengan mata.");
	if (views.length !== 3) throw new Error(`Harus ada 3 tampilan, yang ketemu ${views.length}`);
	fs.mkdirSync(dir, { recursive: true });
	const tallest = Math.max(...views.map((v) => v.h));
	views.forEach((v, i) => {
		const out = height ? shrink(v, Math.round((v.h / tallest) * Number(height))) : v;
		const target = path.join(dir, `${name}_${VIEWS[i]}.png`);
		png.write(target, out);
		console.log(`${target}: ${out.w}x${out.h}`);
	});
}
