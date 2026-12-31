# Prompt Karakter untuk AI

Terakhir diperbarui: 31 Desember 2026

Prompt ditulis dalam bahasa Inggris karena AI gambar biasanya lebih nurut. Karakter kita harus orisinal.

**Prompt 1 sudah selesai.** Hasilnya ada di `aset-mentah/dasar-v1.png`. Setiap kali di bawah tertulis `dasar.png`, lampirkan file itu.

## Cara pakai

1. Jalankan **Prompt 1** dulu. Ulangi sampai karakternya cocok.
2. Simpan hasilnya di folder `aset-mentah` dengan nama `dasar.png`. Tes dulu gambar ini di game sebelum lanjut.
3. Untuk prompt berikutnya, selalu **lampirkan `dasar.png`**, supaya karakternya tetap sama.
4. Kalau ada tulisan `[DIRECTION]`, jalankan prompt itu tiga kali dengan pengganti ini:

| Arah | Ganti `[DIRECTION]` dengan | Akhiran nama file |
|---|---|---|
| Depan | `seen from the front, facing the viewer` | `_depan` |
| Belakang | `seen from behind, facing away from the viewer` | `_belakang` |
| Samping | `seen from the side, facing left` | `_samping` |

Kenapa warnanya aneh:

- **Latar magenta** supaya latarnya gampang dihapus dengan script.
- **Alat hijau dan cyan** supaya alat bisa dipisah dari badan, lalu diwarnai per tingkat (kayu sampai ghost ore).
- **Kepala botak** karena rambut dan topi ditempel terpisah.

## Prompt 1: karakter dasar

Ukuran gambar: melebar (3:2). Nama file: `dasar.png`

```text
Pixel art character reference sheet for a 2D farming RPG. One original character shown three times in a single row, standing still in a neutral pose: front view, back view, and left side view (facing left). Same character, same height, feet on the same ground line, evenly spaced, nothing overlapping.

Character: a young adult farmer with a completely bald, smooth head, no hair and no hat (hair is added later). Plain friendly face, light tan skin. Cream shirt with rolled-up sleeves, worn dark blue denim overalls, brown boots. Empty hands, arms relaxed and slightly away from the body.

Proportions: stylized, about 3.5 heads tall, slightly large head, slightly oversized hands and boots.

Style: modern pixel art inspired by 16-bit games, with a nostalgic 1990s anime feeling. The figure is about 120 art pixels tall. Large, clearly visible square pixels, all the same size and aligned to one grid. Dark navy-purple outline, never pure black. Flat cel shading with only 2 or 3 tones per color, light from the upper left. Muted, slightly faded retro palette of warm browns, dusty blues and cream, 20 colors at most. Small simple eyes. No anti-aliasing, no blur, no gradients, no dithering.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no border. Do not use magenta, pure green or pure cyan anywhere on the character.
```

## Prompt 2: jalan (3 kali, per arah)

Lampirkan `dasar.png`. Ukuran: melebar (3:2). Nama file: `jalan_depan.png`, dan seterusnya.

```text
Use the attached image as the exact character reference. Keep the same bald head, face, clothes, colors, proportions, height and pixel size.

Pixel art sprite sheet of this character walking, [DIRECTION]. Exactly 6 frames in a grid of 3 columns and 2 rows, read left to right, top to bottom. One smooth looping walk cycle:
1. right foot forward, touching the ground
2. weight on the right foot, body slightly lower
3. left leg passing, body slightly higher
4. left foot forward, touching the ground
5. weight on the left foot, body slightly lower
6. right leg passing, body slightly higher
Arms swing opposite to the legs. The direction never changes between frames. The head stays the same shape in every frame. The character is centered in each cell at the same scale, with the same ground line in each row.

Large crisp square pixels on one grid, dark navy-purple outline, flat 2 or 3 tone shading, no anti-aliasing, no blur.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no grid lines, no border.
```

## Prompt 3: mencangkul (3 kali, per arah)

Lampirkan `dasar.png`. Ukuran: kotak (1:1). Nama file: `cangkul_depan.png`, dan seterusnya.

```text
Use the attached image as the exact character reference. Keep the same bald head, face, clothes, colors, proportions, height and pixel size.

Pixel art sprite sheet of this character digging soil with a farming hoe held in both hands, [DIRECTION]. Exactly 4 frames in a grid of 2 columns and 2 rows, read left to right, top to bottom:
1. wind-up, hoe raised above the shoulder
2. swinging down, body leaning forward
3. impact, hoe blade in the ground, knees bent
4. recovery, pulling the hoe back up
The direction never changes between frames. The character is at the same scale in each cell, with the same ground line in each row, and enough empty space around it so the hoe is never cut off.

The hoe is a flat color guide: the handle is solid pure green #00FF00 and the metal blade is solid pure cyan #00FFFF, with no outline and no shading on the hoe. The hands are drawn in front of the handle.

Large crisp square pixels on one grid, dark navy-purple outline on the character, flat 2 or 3 tone shading, no anti-aliasing, no blur.

Background: one flat solid magenta color, #FF00FF. No soil, no shadow, no floor, no text, no grid lines, no border.
```

## Prompt 4: menyiram (3 kali, per arah)

Lampirkan `dasar.png`. Ukuran: kotak (1:1). Nama file: `siram_depan.png`, dan seterusnya.

```text
Use the attached image as the exact character reference. Keep the same bald head, face, clothes, colors, proportions, height and pixel size.

Pixel art sprite sheet of this character watering plants with a watering can held in both hands, [DIRECTION]. Exactly 4 frames in a grid of 2 columns and 2 rows, read left to right, top to bottom:
1. holding the can upright at waist height
2. starting to tilt the can forward
3. can fully tilted, body leaning slightly forward
4. returning the can upright
The direction never changes between frames. The character is at the same scale in each cell, with the same ground line in each row, and enough empty space around it so the can is never cut off.

The watering can is a flat color guide: the handle is solid pure green #00FF00 and the body and spout are solid pure cyan #00FFFF, with no outline and no shading on the can. Do not draw any water. The hands are drawn in front of the handle.

Large crisp square pixels on one grid, dark navy-purple outline on the character, flat 2 or 3 tone shading, no anti-aliasing, no blur.

Background: one flat solid magenta color, #FF00FF. No shadow, no floor, no text, no grid lines, no border.
```

## Prompt 5: menanam dan panen (3 kali, per arah)

Lampirkan `dasar.png`. Ukuran: melebar (3:2). Nama file: `ambil_depan.png`, dan seterusnya.

```text
Use the attached image as the exact character reference. Keep the same bald head, face, clothes, colors, proportions, height and pixel size.

Pixel art sprite sheet of this character crouching to reach the ground with one hand, [DIRECTION]. Exactly 3 frames in a single row, read left to right:
1. starting to bend the knees, one hand moving down
2. crouched low, hand touching the ground
3. rising back up, hand held in front of the chest
Empty hands in every frame. The direction never changes between frames. The character is at the same scale in each frame, with the same ground line.

Large crisp square pixels on one grid, dark navy-purple outline, flat 2 or 3 tone shading, no anti-aliasing, no blur.

Background: one flat solid magenta color, #FF00FF. No plants, no shadow, no floor, no text, no border.
```

## Prompt 6: kepala dan rambut (1 kali)

Lampirkan `dasar.png`. Ukuran: kotak (1:1). Nama file: `rambut.png`

```text
Use the attached image as the exact reference for the head: same head size, same face, same skin color, same pixel size.

Pixel art sheet of heads only, cut off cleanly at the neck, with no body. A grid of 3 columns and 3 rows. Columns: front view, back view, left side view (facing left). Rows, one hairstyle each:
1. short messy hair, dark brown
2. shoulder-length wavy hair, auburn
3. fluffy medium-length hair with bangs over the forehead, ash blond
Large, clear hair shapes with a strong silhouette. The head has exactly the same size and position in every cell.

Large crisp square pixels on one grid, dark navy-purple outline, flat 2 or 3 tone shading, no anti-aliasing, no blur.

Background: one flat solid magenta color, #FF00FF. No shadow, no text, no grid lines, no border.
```

## Prompt 7: topi (1 kali)

Lampirkan `dasar.png`. Ukuran: melebar (3:2). Nama file: `topi.png`

```text
Use the attached image as the size reference: each hat must fit the head of this character, at the same pixel size.

Pixel art sheet of hats only, with no head and no body. A grid of 3 columns and 2 rows. Columns: front view, back view, left side view (facing left). Rows, one hat each:
1. wide-brimmed straw farmer hat with a dusty red ribbon
2. knitted beanie with two small animal ears, warm brown
Each hat has the same size and position in every cell.

Large crisp square pixels on one grid, dark navy-purple outline, flat 2 or 3 tone shading, no anti-aliasing, no blur.

Background: one flat solid magenta color, #FF00FF. No shadow, no text, no grid lines, no border.
```

## Prompt 8: outfit kedua

Kerjakan setelah semua gambar outfit pertama beres. Lampirkan satu gambar outfit pertama, misalnya `jalan_depan.png`, lalu ulangi untuk setiap gambar. Nama file: `outfit2_jalan_depan.png`, dan seterusnya.

```text
Edit the attached sprite sheet. Change only the clothes. Keep every pose, frame position, head, face, skin color, tool, pixel size and the magenta background exactly the same.

New clothes in every frame: an oversized rust-brown hoodie, black knee-length shorts, and white high-top sneakers. The same outfit in every frame, with the same flat 2 or 3 tone shading and dark navy-purple outline.

Do not add, remove or move any frame.
```

## Cek hasil sebelum disimpan

- [ ] Jumlah frame pas, dan tidak ada yang terpotong.
- [ ] Tinggi karakter sama di semua frame.
- [ ] Baju dan warnanya sama seperti `dasar.png`.
- [ ] Latar magenta polos, tanpa bayangan.
- [ ] Alat hijau dan cyan polos, dan tangan ada di depan gagang.
- [ ] Disimpan sebagai PNG, bukan JPG atau screenshot.

Kalau ada yang salah, balas di chat AI yang sama, misalnya: `Frame 3 is taller than the others. Fix only that and keep everything else the same.`
