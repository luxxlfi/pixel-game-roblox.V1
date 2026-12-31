// Bikin tempat tes: kota demo + 10 NPC kita dari aset/npc, tanpa upload gambar ke Roblox.
// Pakai: node tools/tes-npc/buat.js   lalu buka referensi/Tes-NPC.rbxl
const fs = require('fs'), path = require('path'), cp = require('child_process');
const png = require('../png.js');
const akar = path.join(__dirname, '../..');
const keluar = path.join(akar, 'referensi/tes-npc');
const NPC = ['pandai_besi', 'pedagang', 'marketplace', 'kepala_desa', 'quest', 'tukang_kayu', 'peternak', 'nelayan', 'penjahit', 'koki'];
const ARAH = ['depan', 'belakang', 'samping'];

fs.rmSync(keluar, { recursive: true, force: true });
fs.mkdirSync(path.join(keluar, 'gambar'), { recursive: true });
for (const n of NPC) for (const a of ARAH) {
  const g = png.read(path.join(akar, 'aset/npc', `${n}_${a}.png`));
  // Piksel transparan dibuat hitam penuh supaya tidak ada sisa warna di tepi.
  const d = Buffer.from(g.data);
  for (let i = 0; i < d.length; i += 4) if (d[i + 3] === 0) d[i] = d[i + 1] = d[i + 2] = 0;
  fs.writeFileSync(path.join(keluar, 'gambar', `${n}_${a}.luau`), `return { w = ${g.w}, h = ${g.h}, data = "${d.toString('base64')}" }\n`);
}
fs.copyFileSync(path.join(__dirname, 'NpcTes.client.luau'), path.join(keluar, 'NpcTes.client.luau'));

// Pakai susunan demo apa adanya, cuma jalurnya digeser dan skrip tes ditambah.
const demo = JSON.parse(fs.readFileSync(path.join(akar, 'referensi/2.5d-demo/place.project.json'), 'utf8'));
const geser = (o) => { for (const k in o) { if (k === '$path') o[k] = '../2.5d-demo/' + o[k]; else if (o[k] && typeof o[k] === 'object' && k !== '$properties') geser(o[k]); } };
geser(demo.tree);
demo.name = 'TesNPC';
demo.tree.ReplicatedStorage.GambarNPC = { $path: 'gambar' };
demo.tree.StarterPlayer.StarterPlayerScripts.NpcTes = { $path: 'NpcTes.client.luau' };
fs.writeFileSync(path.join(keluar, 'tes.project.json'), JSON.stringify(demo, null, 2));

let rojo = 'rojo';
if (cp.spawnSync(rojo, ['--version']).error) {
  const wadah = path.join(process.env.LOCALAPPDATA, 'Microsoft/WinGet/Packages');
  rojo = path.join(wadah, fs.readdirSync(wadah).find((x) => x.startsWith('Rojo')), 'rojo.exe');
}
const r = cp.spawnSync(rojo, ['build', path.join(keluar, 'tes.project.json'), '-o', path.join(akar, 'referensi/Tes-NPC.rbxl')], { encoding: 'utf8' });
process.stdout.write(r.stdout + r.stderr);
process.exit(r.status);
