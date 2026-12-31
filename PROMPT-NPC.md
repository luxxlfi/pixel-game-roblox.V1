# NPC

Terakhir diperbarui: 31 Desember 2026

Semua NPC diam di tempat dan hanya menengok ke 4 arah. NPC tidak dikustom, jadi rambut, topi, dan bajunya langsung digambar jadi satu. Setiap NPC cukup **1 gambar** berisi 3 tampilan: depan, belakang, dan samping kiri. Samping kanan dibalik otomatis.

Tinggi NPC sekitar 122 piksel, mengikuti gaya gambar pandai besi. Monster memakai goblin dari demo dulu.

## Daftar NPC

| No | Status | NPC | Tugas | Nama file |
|---|---|---|---|---|
| 1 | Selesai | Pandai besi | Upgrade alat, jual ore sampai besi | `npc_pandai_besi.png` |
| 2 | Selesai | Pedagang toko umum | Jual bibit dan bahan dasar, beli barang pemain | `npc_pedagang.png` |
| 3 | Selesai | Penjaga marketplace | Buka marketplace antar pemain | `npc_marketplace.png` |
| 4 | Selesai | Kepala desa | Quest cerita, ngajarin pemain baru | `npc_kepala_desa.png` |
| 5 | Selesai | Petugas papan quest | Quest harian | `npc_quest.png` |
| 6 | Selesai | Tukang kayu | Upgrade rumah dan kandang, jual peti, pagar, sprinkler | `npc_tukang_kayu.png` |
| 7 | Selesai | Peternak | Jual hewan dan pakan, beli balik hewan | `npc_peternak.png` |
| 8 | Selesai | Nelayan | Semua soal pancing dan ikan | `npc_nelayan.png` |
| 9 | Selesai | Penjahit | Jual dan crafting outfit dan topi | `npc_penjahit.png` |
| 10 | Selesai | Koki | Makanan buff dan resepnya | `npc_koki.png` |

Nanti kalau dibutuhkan:

- Penambang tua: quest gua dan ore.
- NPC event: muncul saat admin mengadakan event.

## Cara pakai

1. Lampirkan `aset-mentah/npc_pandai_besi.png` di setiap prompt, supaya gayanya sama.
2. Simpan hasilnya sebagai PNG di folder `aset-mentah` dengan nama file di tabel.
3. Potong menjadi sprite: `node tools/potong-npc.js aset-mentah/npc_koki.png aset/npc koki`

## Prompt 3: penjaga marketplace

Nama file: `npc_marketplace.png`

```text
Use the attached image as the exact reference for the drawing style, pixel size, head size, layout and background. Draw a completely different character in the same style.

Pixel art NPC sheet for a 2D farming RPG. One original character shown three times in a single row, standing still in the same positions as the reference: front view, back view, and left side view (facing left). Same height in all three views, feet on the same ground line, nothing overlapping.

Character: a tidy young clerk woman. Sleek black bob haircut and large round glasses. White shirt with a red bow tie, teal waistcoat (teal on the front, the back and the side), long dark skirt, black shoes. Body shape: slim. Empty hands, arms relaxed.

The three views must match each other: same hair, same clothes and same colors from the front, the back and the side.

Keep the same large crisp square pixels on one grid, dark outline, flat 2 or 3 tone shading and muted retro colors. No anti-aliasing, no blur, no gradients.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta, pink or purple anywhere on the character.
```

## Prompt 4: kepala desa

Nama file: `npc_kepala_desa.png`

```text
Use the attached image as the exact reference for the drawing style, pixel size, head size, layout and background. Draw a completely different character in the same style.

Pixel art NPC sheet for a 2D farming RPG. One original character shown three times in a single row, standing still in the same positions as the reference: front view, back view, and left side view (facing left). Same height in all three views, feet on the same ground line, nothing overlapping.

Character: a kind elderly village chief man. Big fluffy white beard, bushy white eyebrows, wide round straw hat. Long dusty red robe with a cream sash around the waist, sandals. Body shape: short and slightly hunched, clearly shorter than the reference. Empty hands, arms relaxed.

The three views must match each other: same hair, same clothes and same colors from the front, the back and the side.

Keep the same large crisp square pixels on one grid, dark outline, flat 2 or 3 tone shading and muted retro colors. No anti-aliasing, no blur, no gradients.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta, pink or purple anywhere on the character.
```

## Prompt 5: petugas papan quest

Nama file: `npc_quest.png`

```text
Use the attached image as the exact reference for the drawing style, pixel size, head size, layout and background. Draw a completely different character in the same style.

Pixel art NPC sheet for a 2D farming RPG. One original character shown three times in a single row, standing still in the same positions as the reference: front view, back view, and left side view (facing left). Same height in all three views, feet on the same ground line, nothing overlapping.

Character: an energetic young adult messenger woman. Orange hair in two big side buns, blue pilot goggles on the forehead. Bright yellow short jacket, dark blue trousers, brown boots. Body shape: small and light, a little shorter than the reference. Empty hands, arms relaxed.

The three views must match each other: same hair, same clothes and same colors from the front, the back and the side.

Keep the same large crisp square pixels on one grid, dark outline, flat 2 or 3 tone shading and muted retro colors. No anti-aliasing, no blur, no gradients.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta, pink or purple anywhere on the character.
```

## Prompt 6: tukang kayu

Nama file: `npc_tukang_kayu.png`

```text
Use the attached image as the exact reference for the drawing style, pixel size, head size, layout and background. Draw a completely different character in the same style.

Pixel art NPC sheet for a 2D farming RPG. One original character shown three times in a single row, standing still in the same positions as the reference: front view, back view, and left side view (facing left). Same height in all three views, feet on the same ground line, nothing overlapping.

Character: a carpenter man. Messy blond hair and a short stubble beard. Rust red checkered shirt with rolled-up sleeves, dark blue work trousers with suspenders, brown tool belt, heavy boots. Body shape: lanky with long legs, a little taller than the reference. Empty hands, arms relaxed.

The three views must match each other: same hair, same clothes and same colors from the front, the back and the side.

Keep the same large crisp square pixels on one grid, dark outline, flat 2 or 3 tone shading and muted retro colors. No anti-aliasing, no blur, no gradients.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta, pink or purple anywhere on the character.
```

## Prompt 7: peternak

Nama file: `npc_peternak.png`

```text
Use the attached image as the exact reference for the drawing style, pixel size, head size, layout and background. Draw a completely different character in the same style.

Pixel art NPC sheet for a 2D farming RPG. One original character shown three times in a single row, standing still in the same positions as the reference: front view, back view, and left side view (facing left). Same height in all three views, feet on the same ground line, nothing overlapping.

Character: a warm-hearted rancher woman. Two thick long brown braids, wide-brimmed brown leather hat. White blouse, fluffy cream wool vest, faded blue long skirt, tall dark green rubber boots. Body shape: sturdy. Empty hands, arms relaxed.

The three views must match each other: same hair, same clothes and same colors from the front, the back and the side.

Keep the same large crisp square pixels on one grid, dark outline, flat 2 or 3 tone shading and muted retro colors. No anti-aliasing, no blur, no gradients.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta, pink or purple anywhere on the character.
```

## Prompt 8: nelayan

Nama file: `npc_nelayan.png`

```text
Use the attached image as the exact reference for the drawing style, pixel size, head size, layout and background. Draw a completely different character in the same style.

Pixel art NPC sheet for a 2D farming RPG. One original character shown three times in a single row, standing still in the same positions as the reference: front view, back view, and left side view (facing left). Same height in all three views, feet on the same ground line, nothing overlapping.

Character: a weathered old fisherman. Short grey beard, bright yellow rain hat with a wide brim. Long yellow raincoat, navy striped sweater visible at the collar, dark rubber boots. Body shape: broad and heavy. Empty hands, arms relaxed.

The three views must match each other: same hair, same clothes and same colors from the front, the back and the side.

Keep the same large crisp square pixels on one grid, dark outline, flat 2 or 3 tone shading and muted retro colors. No anti-aliasing, no blur, no gradients.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta, pink or purple anywhere on the character.
```

## Prompt 9: penjahit

Nama file: `npc_penjahit.png`

```text
Use the attached image as the exact reference for the drawing style, pixel size, head size, layout and background. Draw a completely different character in the same style.

Pixel art NPC sheet for a 2D farming RPG. One original character shown three times in a single row, standing still in the same positions as the reference: front view, back view, and left side view (facing left). Same height in all three views, feet on the same ground line, nothing overlapping.

Character: a very stylish young fashion designer man, the best dressed person in town. Swept-back silver hair with short shaved sides, small round amber sunglasses, gold earrings on both ears. Long open cream coat reaching the knees, with wide lapels and black trim. Fitted black turtleneck, high-waisted wide-leg charcoal trousers with a gold belt buckle, polished black and white shoes. A yellow measuring tape hangs evenly around the neck like a scarf. Confident look with a slight smile. Body shape: tall and slim. Empty hands, arms relaxed.

The three views must match each other: same hair, same clothes and same colors from the front, the back and the side.

Keep the same large crisp square pixels on one grid, dark outline, flat 2 or 3 tone shading and muted retro colors. No anti-aliasing, no blur, no gradients.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta, pink or purple anywhere on the character.
```

## Prompt 10: koki

Nama file: `npc_koki.png`

Prompt ini memakai mode edit gambar, supaya hasilnya tetap mirip walaupun ganti AI. Untuk NPC lain, ganti saja bagian `New character`.

```text
Edit the attached image. Keep the same canvas size, the same flat magenta background #FF00FF, the same three positions (front view, back view, left side view facing left), the same head size, the same total height and the same ground line. Replace only the character with a new one.

New character: a big, jolly cook man. Tall puffy white chef hat, round red cheeks, small black goatee. White double-breasted chef jacket, red neckerchief, dark grey checkered trousers, black clogs. Body shape: very round and heavy, with a big belly and short legs, clearly wider than the original character. Empty hands, arms relaxed.

Copy the drawing style of the attached image exactly:
- Pixel grid: every art pixel is a perfect square and has the same size as in the attached image. All pixels line up on one single grid across the whole picture. Never mix different pixel sizes. The figure, including the hat, is about 120 art pixels tall.
- Outline: thin dark maroon-brown line, 1 art pixel thick. Never pure black, never thicker.
- Colors: warm, muted, slightly faded, with 3 tones per material and small pixel shading in the folds.
- Face: same small eyes, simple nose and small mouth as in the attached image.

The three views must match each other: same hat, same clothes and same colors from the front, the back and the side.

Do not make it smoother, sharper or more cartoon-like than the attached image. No anti-aliasing, no blur, no gradients, no shadow, no floor, no text, no border. Do not use magenta, pink or purple on the character.
```
