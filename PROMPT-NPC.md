# NPC

Terakhir diperbarui: 31 Desember 2026

Semua NPC diam di tempat dan hanya menengok ke 4 arah. NPC tidak dikustom, jadi rambut, topi, dan bajunya langsung digambar jadi satu. Setiap NPC cukup **1 gambar** berisi 3 tampilan: depan, belakang, dan samping kiri. Samping kanan dibalik otomatis.

Monster memakai goblin dari demo dulu.

## Daftar NPC (usulan)

| No | NPC | Tugas | Nama file |
|---|---|---|---|
| 1 | [ ] Pandai besi | Upgrade alat, jual ore sampai besi | `npc_pandai_besi.png` |
| 2 | [ ] Pedagang toko umum | Jual bibit dan bahan dasar, beli barang pemain | `npc_pedagang.png` |
| 3 | [ ] Penjaga marketplace | Buka marketplace antar pemain | `npc_marketplace.png` |
| 4 | [ ] Kepala desa | Quest cerita, ngajarin pemain baru | `npc_kepala_desa.png` |
| 5 | [ ] Petugas papan quest | Quest harian | `npc_quest.png` |
| 6 | [ ] Tukang kayu | Upgrade rumah dan kandang, jual peti, pagar, sprinkler | `npc_tukang_kayu.png` |
| 7 | [ ] Peternak | Jual hewan dan pakan, beli balik hewan | `npc_peternak.png` |
| 8 | [ ] Nelayan | Semua soal pancing dan ikan | `npc_nelayan.png` |
| 9 | [ ] Penjahit | Jual dan crafting outfit dan topi | `npc_penjahit.png` |
| 10 | [ ] Koki | Makanan buff dan resepnya | `npc_koki.png` |

Nanti kalau dibutuhkan:

- [ ] Penambang tua: quest gua dan ore.
- [ ] NPC event: muncul saat admin mengadakan event.

## Cara pakai

1. Coba **satu NPC dulu**, yaitu pandai besi. Tes hasilnya sebelum lanjut ke yang lain.
2. Setelah cocok, lampirkan gambar pandai besi di prompt berikutnya dan tambahkan kalimat ini di awal: `Match the pixel size, proportions and drawing style of the attached image, but draw a completely different character.`
3. Ukuran gambar melebar (3:2 atau 16:9), disimpan sebagai PNG di folder `aset-mentah`.

Kalau pikselnya masih terlalu kecil, balas di chat yang sama: `The pixels are too small. Redraw it as a 50 pixel tall sprite with much bigger blocks and fewer details.`

## Prompt 1: pandai besi

Nama file: `npc_pandai_besi.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: a stout, broad-shouldered blacksmith woman in her forties. Short dark curly hair tied with a wide orange headband, soot marks on the cheeks. Sleeveless grey shirt, long heavy brown leather apron, thick dark gloves, dark boots. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```

## Prompt 2: pedagang toko umum

Nama file: `npc_pedagang.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: a cheerful, round middle-aged shopkeeper man. Big brown mustache, flat green cap. Cream shirt, dark green vest, mustard yellow apron, brown trousers, simple shoes. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```

## Prompt 3: penjaga marketplace

Nama file: `npc_marketplace.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: a slim, tidy young clerk woman. Sleek black bob haircut, large round glasses. White shirt with a red bow tie, teal waistcoat, long dark skirt, black shoes. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```

## Prompt 4: kepala desa

Nama file: `npc_kepala_desa.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: a short, kind elderly village chief man. Big fluffy white beard and bushy white eyebrows, wide round straw hat. Long dusty red robe with a cream sash around the waist, sandals. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```

## Prompt 5: petugas papan quest

Nama file: `npc_quest.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: an energetic teenage messenger girl. Orange hair in two big side buns, blue pilot goggles on the forehead. Bright yellow short jacket, dark blue shorts, long striped socks, brown boots. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```

## Prompt 6: tukang kayu

Nama file: `npc_tukang_kayu.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: a tall, lanky carpenter man. Messy blond hair and a short stubble beard. Rust red checkered shirt with rolled-up sleeves, dark blue work trousers with suspenders, brown tool belt, heavy boots. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```

## Prompt 7: peternak

Nama file: `npc_peternak.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: a sturdy, warm-hearted rancher woman. Two thick long brown braids, wide-brimmed brown leather hat. White blouse, fluffy cream wool vest, faded blue long skirt, tall green rubber boots. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```

## Prompt 8: nelayan

Nama file: `npc_nelayan.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: a weathered old fisherman. Short grey beard, bright yellow rain hat with a wide brim. Long yellow raincoat, navy striped sweater visible at the collar, dark rubber boots. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```

## Prompt 9: penjahit

Nama file: `npc_penjahit.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: an elegant, eccentric tailor man. Tall swept-up lavender hair, thin curled mustache. Fitted dark plum suit, yellow measuring tape hanging evenly around the neck, pointed shoes. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```

## Prompt 10: koki

Nama file: `npc_koki.png`

```text
Pixel art NPC sprite sheet for a 2D farming RPG. One original character shown three times in a single row, standing still: front view, back view, and left side view (facing left). Same character and same height in all three views, feet on the same ground line, evenly spaced, nothing overlapping.

Character: a big, jolly cook man. Tall puffy white chef hat, round red cheeks, small black goatee. White double-breasted chef jacket, red neckerchief, dark checkered trousers, black clogs. Empty hands, arms relaxed. The design is symmetrical, with no detail on only one side of the body.

Proportions: cute and stylized, NOT realistic. The head, including hair or hat, takes up about 40 percent of the total height. The whole figure is about 2.5 heads tall, with a short torso, short thin legs and small feet.

Resolution: a very low resolution sprite, only 50 pixels tall, enlarged with hard square pixels. The whole figure is only about 50 blocks high and about 28 blocks wide, so every block looks big and chunky. Simplify everything: each eye is 1 or 2 blocks, no separate fingers, no fabric wrinkles, no tiny details. All blocks are the same size and aligned to one grid.

Style: nostalgic 1990s anime feeling. Dark navy-purple outline, never pure black. Flat shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette, 20 colors at most. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta anywhere on the character.
```
