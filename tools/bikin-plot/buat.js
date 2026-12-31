// Bikin file place plot yang masih kosong: kode kita, material, dan bahan demo. Map-nya disusun SusunPlot.luau di Studio.
// Pakai: node tools/bikin-plot/buat.js   (menolak jalan kalau place/Plot.rbxl sudah ada, supaya map yang diedit aman)
const fs = require('fs'), path = require('path'), cp = require('child_process');
const akar = path.join(__dirname, '../..');
const hasil = path.join(akar, 'place/Plot.rbxl');
if (fs.existsSync(hasil) && !process.argv.includes('--timpa')) {
  console.error('place/Plot.rbxl sudah ada. Isinya mungkin sudah diatur di Studio, jadi tidak ditimpa.');
  process.exit(1);
}
const p = JSON.parse(fs.readFileSync(path.join(akar, 'default.project.json'), 'utf8'));
p.name = 'Plot';
p.tree.ServerStorage = {
  SusunPlot: { $path: 'tools/bikin-plot/SusunPlot.luau' },
  _Demo: { $className: 'Folder', GreenHills: { $path: 'referensi/2.5d-demo/areas/GreenHills.rbxm' }, StarterTown: { $path: 'referensi/2.5d-demo/areas/StarterTown.rbxm' } },
};
p.tree.Workspace = { $properties: { StreamingEnabled: false } };
p.tree.Lighting = { $properties: { LightingStyle: 'Realistic', PrioritizeLightingQuality: true } };
const sementara = path.join(akar, '_plot.project.json');
fs.writeFileSync(sementara, JSON.stringify(p, null, 2));
let rojo = 'rojo';
if (cp.spawnSync(rojo, ['--version']).error) {
  const wadah = path.join(process.env.LOCALAPPDATA, 'Microsoft/WinGet/Packages');
  rojo = path.join(wadah, fs.readdirSync(wadah).find((x) => x.startsWith('Rojo')), 'rojo.exe');
}
fs.mkdirSync(path.dirname(hasil), { recursive: true });
const r = cp.spawnSync(rojo, ['build', sementara, '-o', hasil], { encoding: 'utf8' });
fs.unlinkSync(sementara);
process.stdout.write(r.stdout + r.stderr);
process.exit(r.status);
