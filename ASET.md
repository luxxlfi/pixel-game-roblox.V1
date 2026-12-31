# Daftar Aset

Terakhir diperbarui: 31 Desember 2026

Jumlah gambar di bawah masih perkiraan. Aset yang sudah ada di demo 2.5D Roblox ditandai **demo**, jadi tidak perlu digambar.

## Aturan gambar

Gaya karakter mengikuti gambar pandai besi di `aset-mentah/npc_pandai_besi.png`. Pikselnya lebih halus daripada dunia demo, dan itu sudah dipilih.

- Tinggi karakter dan NPC: sekitar 122 piksel (karakter demo sekitar 38). Di game tingginya 4 stud, hasil tes di kota demo: sejajar dengan warga demo dan pas dengan pintu 4,4 stud. Kepala desa dikecilkan 10%.
- Kanvas karakter: 256x256 piksel per frame, latar transparan, supaya ayunan alat tidak terpotong.
- Arah: depan, belakang, dan samping kiri. Samping kanan dibalik otomatis.
- Animasi jalan: 6 frame, 8 frame per detik.
- Gambar di ukuran asli. Memperbesar gambar dilakukan dengan script.
- Tingkat alat (kayu sampai ghost ore) dan variasi warna dibuat dengan mengganti warna, bukan digambar ulang.
- Badan dan outfit, kepala dan rambut, topi, dan alat disimpan di file terpisah.
- Prompt AI untuk karakter ada di `PROMPT-KARAKTER.md`, dan untuk NPC ada di `PROMPT-NPC.md`.

## Tahap 1: versi pertama

Target: karakter bisa jalan, mencangkul, menanam, menyiram, dan panen di satu plot.

### Karakter

| Aset | Hitungan | Gambar |
|---|---|---|
| [ ] Outfit 1: diam 1, jalan 6, mencangkul 4, menyiram 4, menanam dan panen 3 | 18 frame x 3 arah | 54 |
| [ ] Outfit 2, gerakan yang sama | 18 frame x 3 arah | 54 |
| [ ] Kepala dan rambut, 3 model | 3 model x 3 arah | 9 |
| [ ] Topi, 2 model | 2 model x 3 arah | 6 |
| [ ] Cangkul di tangan | 4 frame x 3 arah | 12 |
| [ ] Penyiram di tangan | 4 frame x 3 arah | 12 |

### Farming

| Aset | Hitungan | Gambar |
|---|---|---|
| [ ] Wortel: bibit, kecil, besar, matang | 4 tahap | 4 |
| [ ] Kentang: bibit, kecil, besar, matang | 4 tahap | 4 |
| [ ] Tanah dicangkul: kering dan basah | 2 | 2 |
| [ ] Ikon: cangkul, penyiram, wortel, kentang, 2 bibit, tas, koin | 8 | 8 |

Wortel, kentang, dan semua ikon di atas sudah punya **gambar sementara** 16x16 di `src/client/PixelArt.luau`. Game sudah bisa dimainkan, dan gambarnya tinggal diganti nanti.

Total tahap 1: sekitar 165 gambar. Dengan satu outfit saja, sekitar 111 gambar.

Dari **demo**: rumput, tanah, pohon, semak, bunga, pagar, batu, air, dan rumah petani.

## Tahap 2: plot lengkap dan kota

| Aset | Hitungan | Gambar |
|---|---|---|
| [ ] Gerakan karakter: kapak dan beliung 4, mancing 4 | 8 frame x 3 arah, per outfit | 24 |
| [ ] Kapak, beliung, dan pancing di tangan | 3 alat x 4 frame x 3 arah | 36 |
| [ ] Ayam, sapi, domba: diam 1, jalan 4, makan 2 | 3 hewan x 7 frame x 3 arah | 63 |
| [ ] Kandang ayam, serta kandang sapi dan domba | 2 | 2 |
| [ ] Batu tembaga dan batu besi | 2 | 2 |
| [ ] Peti: tertutup dan terbuka | 2 | 2 |
| [ ] Sprinkler, papan marketplace, kotak barang tidak laku | 3 | 3 |
| [ ] Pelampung pancing | 2 frame | 2 |
| [ ] Ikon ikan: 5 ikan kolam dan 8 ikan laut | 13 | 13 |
| [ ] Ikon bahan: kayu, batu, arang, tembaga, besi, baja, telur, susu, wol, pakan | 10 | 10 |
| [ ] Ikon alat: kapak, beliung, pancing | 3 | 3 |

Dari **demo**: rumah kota dan kincir.

NPC kota **sudah selesai**: 10 NPC, masing-masing 3 gambar, ada di folder `aset/npc`. Daftarnya ada di `PROMPT-NPC.md`.

## Tahap 3: gua

| Aset | Hitungan | Gambar |
|---|---|---|
| [ ] Gerakan karakter: pedang 4, menghindar 3, kena pukul 1 | 8 frame x 3 arah, per outfit | 24 |
| [ ] Pedang di tangan | 4 frame x 3 arah | 12 |
| [ ] Pintu masuk gua dan tangga | 2 | 2 |
| [ ] Batu ore: emas, berlian, obsidian, ghost ore | 4 | 4 |
| [ ] Ikon ore: emas, berlian, obsidian, ghost ore | 4 | 4 |
| [ ] Ikon bahan dari monster | 3 | 3 |
| [ ] Ikon makanan buff | 5 | 5 |
| [ ] Ikon pedang | 1 | 1 |

Dari **demo**: tiga jenis goblin lengkap dengan animasi bertarung, serta tekstur batu untuk dinding dan lantai.

## Suara

Dicari di koleksi gratis Roblox.

- [ ] Langkah kaki, mencangkul, menyiram, panen
- [ ] Menebang, menambang, melempar kail, menarik ikan
- [ ] Memukul, kena pukul, monster kalah
- [ ] Koin, naik level, tombol menu
- [ ] Musik: plot siang, plot malam, kota, gua

## Ditambah lewat update

- [ ] Tanaman baru untuk tier 2 ke atas, 4 gambar per tanaman
- [ ] Outfit baru, sekitar 102 gambar per outfit untuk semua gerakan
- [ ] Rambut dan topi baru, 3 gambar per model
