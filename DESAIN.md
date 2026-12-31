# Desain Game Roblox Pixel

Terakhir diperbarui: 31 Desember 2026

Tanda yang dipakai:

- **Sudah fix**: sudah disetujui.
- **Usulan**: ide dari Claude yang belum disetujui secara jelas. Masih bisa diganti atau dibuang.

## Konsep

- Mirip Stardew Valley, tapi multiplayer: farming, ternak, mancing, dan RPG.
- Tampilan pixel art 2.5D seperti video referensi, dengan kamera sedikit dinaikkan.
- Pemain bisa mengajak orang lain, atau berbagi satu plot dengan orang yang dia setujui.
- Karakter bisa dikustom.
- Tidak ada NPC yang berkeliaran.
- Target pemain 16 tahun ke atas.

## Status topik

| No | Topik | Status |
|---|---|---|
| 1 | Plot | Selesai |
| 2 | Farming | Selesai |
| 3 | Alat dan ore | Selesai |
| 4 | Duit dan toko | Selesai |
| 5 | Kustomisasi karakter | Selesai |
| 6 | Ternak | Selesai |
| 7 | Mancing | Selesai |
| 8 | RPG dan gua | Selesai |
| 9 | Crafting dan quest NPC | Selesai |
| 10 | Level dan tier | Selesai |
| 11 | Map dan kamera | Dibahas |

## 1. Plot

**Sudah fix**

- Acuannya game Roblox "Fast Rob". Plot ada di server atau place yang berbeda.
- Satu orang punya satu plot.
- Kalau pemain A gabung ke plot pemain B, plot A menghilang dan plot B jadi milik berdua.
- Gabung ke plot harus disetujui kedua pemain.
- Plot lama A dibekukan, bukan dihapus. Plot itu kembali saat A keluar dari plot B.
- Hanya pemilik asli yang bisa mengeluarkan anggota.
- Plot luas dari awal, tapi tertutup pohon dan batu. Batu tertentu baru bisa dihancurkan dengan level beliung tertentu.
- Kota memakai server publik, dan setiap plot punya server sendiri.
- Saat pindah atau keluar dari plot, pemain membawa semua item yang bisa masuk inventori. Yang tidak bisa masuk inventori tetap di plot.
- Level alat milik pemain, bukan milik plot.
- Maksimal 4 orang per plot.
- Cooldown pindah plot dicoba 1 hari dulu. Angkanya bisa diubah setelah dites.
- Berkunjung ke plot orang berbeda dengan gabung. Pengunjung hanya main sebentar, dan plotnya sendiri tidak dibekukan.
- Rintangan yang keras ada di area lebih jauh, dengan hadiah di belakangnya.
- Batu di plot menjatuhkan sedikit ore, supaya alat bisa di-upgrade sebelum masuk gua.
- Peti di plot adalah peti bersama. Tidak ada peti pribadi.
- Anggota tetap bisa masuk dan bermain di plot saat pemilik asli offline.
- Pemilik mengatur siapa yang boleh berkunjung: semua orang, teman saja, atau ditutup.
- Setiap plot punya satu rumah yang bisa di-upgrade, dan bagian dalamnya bisa dihias.
- Pemain bisa mengatur dan memindahkan barang di plot lewat mode atur: tap barang, geser, lalu taruh. Barang menempel ke kotak-kotak, dan memindahkannya gratis.
- Yang bisa dipindah: rumah, kandang, peti, pagar, sprinkler (kalau sudah terbuka), dan hiasan. Pohon, batu, dan tanaman yang sedang tumbuh tidak bisa.
- Semua anggota boleh memindahkan apa saja, termasuk rumah dan kandang.
- Semua anggota boleh memasukkan barang yang sudah ditaruh ke inventori, termasuk barang milik anggota lain.
- Dua aturan di atas disengaja, supaya pemain tidak asal memilih orang untuk gabung.
- Barang 3D (furnitur, pagar, peti, bangku, lampu) bisa diputar per 90 derajat. Barang 2D (pohon, tanaman, bunga) tidak bisa.
- Rumah dan kandang tetap menghadap depan, supaya pintunya selalu kelihatan.
- Furnitur memakai aset 3D dari balok dengan material yang sama seperti rumah. Kursi dan kasur hanya pajangan sampai karakter punya pose duduk dan tidur.
- Bagian dalam rumah adalah ruangan terpisah di server yang sama. Pemain masuk lewat pintu dan layar gelap sebentar. Ini masih percobaan.
- Rumah tingkat 1 berukuran 6 x 4 kotak, dengan kasur, lemari, meja, dapur, dan peti. Ruangannya ada di `Plot.DalamRumah`, gambarnya di `aset/plot/rumah-dalam.jpg`.
- Uang, level, dan baju juga ikut pemain. Tanaman yang sedang tumbuh, hewan, dan bangunan tetap di plot.
- Sebelum pemilik menerima anggota baru, muncul peringatan bahwa anggota bisa memindahkan dan mengambil semua barang di plot.

## 2. Farming

**Sudah fix**

- Tanaman tetap tumbuh saat pemain offline. Plot yang dibekukan tetap beku.
- Tidak ada musim. Gantinya, admin mengadakan event.
- Tanaman yang tidak disiram tidak mati, hanya tumbuh 3 kali lebih lambat.
- Tanaman disiram manual. Sprinkler baru terbuka di mid game, pada tier 4 (baja).
- Sekali siram tahan 4 jam.
- Waktu panen antara 5 menit dan 8 jam, tergantung tanamannya.
- Tanaman matang tidak pernah busuk.
- Pengunjung boleh menyiram, tapi tidak boleh memanen.
- Admin punya panel event yang berlaku untuk semua server.
- Makin tinggi tingkat penyiram dan cangkul, makin luas areanya. Contoh: kayu 1 kotak, besi 3 kotak, emas 3x3.
- Bibit dibeli dari NPC, dan jenisnya terbuka per tier.
- Pemain mulai dengan 5 kotak di bawah layar dan 10 kotak di tas. Tas bisa diperbesar nanti lewat upgrade atau crafting.
- Tas naik 5 kotak setiap kali diperbesar: 10, 15, 20, 25, lalu 30. Bayarnya pakai koin dan bahan.
- Lahan awalnya tanah coklat polos. Setelah dicangkul berubah jadi tanah bergaris, dan semua petak menyambung jadi satu hamparan tanpa celah.

**Usulan** (sudah jalan di `place/Plot.rbxl`, angkanya di `src/shared/Crops.luau` dan `Config.luau`)

- Wortel matang 5 menit dan hasilnya 2. Kentang matang 15 menit dan hasilnya 3. Di Studio waktunya dipercepat 20 kali supaya gampang dites.
- Setelah panen, tanahnya tetap tercangkul dan bisa langsung ditanami lagi.
- Satu kotak muat 99 barang, alat 1 per kotak.
- Ukuran tas disimpan di atribut pemain `KotakTas`, dan tampilannya sudah ikut menyesuaikan.
- Kalau tas penuh, panen ditolak dan tanamannya tetap aman.
- Pemain baru mulai dengan cangkul, penyiram, 20 bibit wortel, dan 10 bibit kentang.
- Tombol: klik kiri atau E untuk memakai barang, 1 sampai 5 atau roda mouse untuk memilih, B untuk tas. Di HP ada tombol aksi di kanan layar.

Belum ada: data pemain disimpan, cara memperbesar tas, bibit terbuka per tier, area alat yang lebih luas, dan larangan panen untuk pengunjung.

## 3. Alat dan ore

**Sudah fix**

- Tidak ada sistem energi. Ada item buff, misalnya untuk menambah kecepatan lari.
- Upgrade alat langsung jadi, asalkan tier, ore, dan uangnya cukup.
- Urutan tingkat: kayu, tembaga, besi, baja, emas, berlian, obsidian, ghost ore.
- Baja dibuat dari besi dan arang.
- Setiap ore butuh beliung satu tingkat di bawahnya.
- Bahan dari kayu sampai besi didapat di plot. Emas ke atas didapat di gua.
- Batu dan pohon kecil muncul lagi pelan-pelan di lahan plot yang kosong, supaya tembaga, besi, dan kayu tidak habis.
- Ghost ore hanya muncul malam hari, di gua paling dalam. Untuk itu game memakai siklus siang dan malam: satu hari sekitar 20 menit, dan waktunya sama di semua server.
- Ada enam alat: cangkul, penyiram, beliung, kapak, pancing, dan pedang. Setiap alat di-upgrade sendiri-sendiri.
- Buff berasal dari makanan dan minuman, dan bisa ditumpuk.
- Tingkat alat dirilis bertahap. Contoh: saat rilis hanya sampai emas, lalu berlian ke atas menyusul lewat update.
- Buff yang berbeda bisa aktif bersamaan tanpa batas jumlah. Buff yang sama hanya menambah durasi, bukan kekuatannya.

## 4. Duit dan toko

**Sudah fix**

- Ada dua tempat jual: NPC dan marketplace antar pemain.
- NPC membeli barang pemain dengan harga murah.
- NPC menjual barang mentah lebih mahal daripada marketplace, supaya pemain lebih memilih beli dari sesama pemain.
- Marketplace untuk bahan mentah, baja, dan makanan buff. Alat, outfit, dan barang lain tidak bisa dijual di sana.
- Baja dan makanan buff punya batas harga minimal dan maksimal.
- Penjual bebas menaikkan atau menurunkan harga, tapi kenaikannya punya batas maksimal.
- Pemain hanya bisa membeli bahan yang sesuai dengan tier-nya (lihat bagian 10). Contoh: pemain tier 3 (besi) bisa membeli ore sampai besi, tapi belum bisa membeli emas.
- Batas harga dihitung per barang dari harga NPC. Contoh wortel: NPC membeli 10, NPC menjual 20, harga marketplace antara 10 dan 18.
- Barang yang tidak dijual NPC, misalnya ghost ore, memakai batas sendiri: maksimal 3 kali harga beli NPC.
- NPC hanya menjual bahan dasar sampai besi. Emas ke atas harus dicari sendiri atau dibeli di marketplace.
- Aturan tier yang sama berlaku saat membeli ore dari NPC.
- Hasil panen, ternak, ikan, dan kayu bisa dibeli semua pemain, tanpa syarat tier.
- Marketplace berlaku untuk semua server, dan barang tetap bisa laku saat penjualnya offline.
- Potongan 5% dari setiap penjualan di marketplace, supaya uang di game tidak terus menumpuk.
- Maksimal 10 barang dipasang per pemain. Barang yang tidak laku dalam 3 hari kembali ke pemilik lewat kotak di depan plot, disertai pemberitahuan.
- NPC toko diam di kota, jadi tetap sesuai aturan "tidak ada NPC yang berkeliaran".
- Marketplace dibuka di kota, supaya kota tetap ramai.
- Menjual barang ke NPC juga hanya bisa di kota. Tidak ada kotak jual di plot.
- Batas harga baja dan makanan buff dihitung dari harga bahannya: minimal sama dengan harga bahan, maksimal 2 kali harga bahan.
- Baja mengikuti aturan tier (tier 4). Makanan buff bisa dibeli semua tier.

**Usulan** (sudah jalan di `place/Plot.rbxl`, angkanya di `src/shared/Prices.luau` dan `Config.luau`)

- Pemain baru mulai dengan 50 koin.
- Harga awal di NPC:

| Barang | Beli dari NPC | Jual ke NPC |
|---|---|---|
| Bibit wortel | 5 | 2 |
| Bibit kentang | 12 | 5 |
| Wortel | 20 | 10 |
| Kentang | 28 | 14 |

- Pedagang dan kiosnya **sementara** berdiri di plot, di folder `Workspace > Plot > Sementara`, karena map kota belum ada. Begitu kota jadi, keduanya pindah ke sana.

Belum ada: marketplace, map kota, dan aturan tier saat membeli.

## 5. Kustomisasi karakter

**Sudah fix**

- Karakter memakai aset 2D, bukan 3D.
- Yang bisa diganti pemain: outfit full, rambut, topi, dan warnanya.
- Outfit full berarti baju dan celana jadi satu. Pemain tidak bisa mencampur baju dan celana dari outfit berbeda.
- Outfit, rambut, dan topi hanya untuk gaya. Kalau ada efek, hanya efek visual.
- Pemain mendapat 2 outfit gratis di awal.
- Outfit lain didapat dari membeli, crafting, atau hadiah quest NPC.
- Gaya karakter dan NPC mengikuti gambar pandai besi, dengan tinggi sekitar 122 piksel. Karakternya tetap orisinal.
- Gambar karakter dipecah jadi tiga lapisan: badan dan outfit, kepala dan rambut, lalu topi.
- Hanya lapisan badan yang digambar untuk setiap frame gerakan. Kepala, rambut, dan topi cukup digambar per arah hadap, lalu mengikuti posisi kepala.
- Gambar dibuat untuk 3 arah: depan, belakang, dan samping. Arah kiri dibalik dari kanan.
- Variasi warna dibuat otomatis dengan script dari satu gambar.
- Alat digambar terpisah dari badan, supaya outfit tidak perlu digambar ulang untuk setiap tingkat alat.
- Warna kulit dan beberapa rambut dasar gratis dari awal.
- Outfit langka didapat dari event dan juga dari cara lain, misalnya membeli, crafting, atau quest.
- NPC pemberi quest diam di tempat, sama seperti NPC toko.

## 6. Ternak

**Sudah fix**

- Hewan awal ada tiga: ayam (telur), sapi (susu), dan domba (wol). Hewan lain menyusul.
- Wol bisa jadi bahan crafting outfit.
- Hewan yang tidak diberi makan tidak mati, hanya berhenti menghasilkan sampai diberi makan lagi.
- Hewan tidak bisa dipotong, hanya diambil hasilnya. Hewan bisa dijual kembali ke NPC.
- Hewan tetap menghasilkan saat pemain offline, selama pakannya masih ada.
- Hewan butuh kandang. Jumlah hewan dibatasi ukuran kandang, dan kandang bisa di-upgrade.

## 7. Mancing

**Sudah fix**

- Acuannya game Roblox "Fish It". Saat ikan menyambar, pemain cukup tap berkali-kali untuk menariknya.
- Ikan yang tidak sesuai dengan tingkat pancing tidak bisa ditarik.
- Kolam di plot berisi ikan biasa. Laut di kota berisi ikan yang lebih langka.
- Pancing punya tingkat dengan urutan yang sama seperti alat lain, dari kayu sampai ghost ore.
- Makin tinggi tingkat pancing, makin besar peluang mendapat ikan langka.
- Saat ikan terlalu kuat dan lepas, muncul siluetnya dan tulisan tingkat pancing yang dibutuhkan.
- Ikan yang terlalu kuat jarang menyambar, supaya pemain baru tidak sering gagal.

## 8. RPG dan gua

**Sudah fix**

- Combat real-time yang simpel: tap untuk memukul, ditambah satu tombol menghindar.
- Satu gua berlantai-lantai, makin dalam makin susah.
- Urutan ore di gua: emas, berlian, obsidian, lalu ghost ore di lantai paling bawah.
- Setiap beberapa lantai ada titik simpan, jadi pemain tidak mengulang dari atas.
- Kalau kalah, pemain hanya kehilangan sebagian bahan yang didapat di perjalanan itu. Uang, alat, dan isi tas yang dibawa dari rumah tetap aman.
- Ada satu level karakter, yang menambah darah dan sedikit damage.
- Kekuatan utama berasal dari pedang. Tingkat pedang mengikuti urutan alat lain.
- Belum ada class.
- Gua terhubung dengan plot. Siapa pun yang diundang ke plot, baik anggota maupun pengunjung, boleh masuk supaya bisa saling bantu.
- Monster menjatuhkan bahan mentah untuk crafting.
- Ore di gua tidak dibagi otomatis: siapa yang mengambil, dia yang dapat. Orang lain tidak bisa masuk tanpa diundang, jadi tidak perlu aturan khusus.
- Maksimal 8 orang di satu plot dan guanya: 4 anggota dan 4 pengunjung.

## 9. Crafting dan quest NPC

**Sudah fix**

- Yang bisa di-craft: outfit dan topi, makanan buff, baja, dan perlengkapan plot (peti, pagar, sprinkler, kandang).
- Hasil crafting langsung jadi, sama seperti upgrade alat.
- Semua resep outfit terlihat dari awal, tapi baru bisa dibuat kalau level pemain sudah cukup.
- Quest harian: 3 quest pendek setiap hari, misalnya mengantar 10 wortel atau menangkap 5 ikan. Hadiahnya uang.
- Quest cerita: quest berurutan dari NPC di kota, sekaligus mengajari pemain baru. Hadiahnya outfit dan resep.
- Resep selain outfit: yang dasar terbuka dari awal, sisanya terbuka lewat naik level.
- Resep dari quest cerita berupa resep makanan atau perlengkapan plot, karena resep outfit sudah dikunci dengan level.

## 10. Level dan tier

**Sudah fix**

- Level dan tier satu jalur: level naik, tier ikut naik, lalu tier membuka hal baru.
- Upgrade alat butuh tier yang cukup, ore, dan uang. Syarat tier juga mencegah pemain baru memakai ore tinggi pemberian pemain lama.
- XP didapat dari semua kegiatan: panen, ternak, mancing, menambang, melawan monster, dan quest.
- Level maksimal 100. Level 80 ke atas untuk outfit langka dan tambahan darah.
- Sprinkler terbuka di tier 4 (baja).

Angka level di tabel ini masih perkiraan dan akan disesuaikan setelah game bisa dites.

| Tier | Mulai level | Yang terbuka |
|---|---|---|
| 1. Kayu | 1 | Farming, mancing di kolam, 2 outfit gratis |
| 2. Tembaga | 5 | Alat tembaga, ternak ayam |
| 3. Besi | 10 | Alat besi, ternak sapi dan domba |
| 4. Baja | 20 | Alat baja, sprinkler, masuk gua |
| 5. Emas | 30 | Alat emas |
| 6. Berlian | 45 | Alat berlian |
| 7. Obsidian | 60 | Alat obsidian |
| 8. Ghost ore | 80 | Alat ghost ore |

## 11. Map dan kamera

**Sudah fix**

- Kamera miring 25 derajat (demo 15,9), dan sedikit lebih dekat dari demo. Contohnya di `aset/kamera/kamera-25.jpg`.
- Map demo tidak dipakai. Map kita dibuat ulang dari nol, karena demo itu RPG dan konsep game kita berbeda.
- Kamera tetap menghadap satu arah, jadi semua bangunan menghadap kamera dan tidak ada benda tinggi di depan jalan atau lahan.
- Aset demo (rumah, pohon, batu, pagar) tetap dipakai sebagai bahan, hanya susunannya yang baru.
- Kota: alun-alun di tengah (kepala desa, papan quest), deretan toko di belakangnya, marketplace di kiri, peternak di kanan, laut dan nelayan di depan. Tidak ada monster di kota.
- Kota kecil saja, dari ujung ke ujung sekitar 30 detik jalan kaki.
- Susunan kota di atas dipakai dulu. Nanti user mengatur sendiri lewat Studio.
- Map disimpan di file place, bukan di kode, supaya susunan yang diubah di Studio tidak tertimpa Rojo. Map plot ada di `place/Plot.rbxl`, dan gambarnya di `aset/plot/`.
- Satu kotak lahan berukuran 4 stud.
- Rumput dan tanah memakai corak dari paket `honeybell-seaside-farm` (folder di sebelah proyek ini), 8 piksel per stud. Contohnya di `aset/plot/tanah-baru.jpg`.
- Corak rumput dan jalan sudah di-upload ke Roblox dan dipasang di material `Kit_grass` dan `Kit_path`, jadi terlihat juga di mode edit Studio. Garis cangkul di lahan digambar saat main oleh `src/client/FieldView.luau`.
- Paketnya berlisensi CC0, jadi bebas dipakai dan dibagikan. Catatannya di `bahan/honeybell/SUMBER.md`.
- Sebelum game di-publish, nyalakan **Allow Mesh / Image APIs** di Experience Settings > Security. Tanpa itu, gambar yang dibuat lewat kode (lahan, tanaman, ikon, pedagang) tidak muncul.
- Pohon yang menutupi pemain jadi tembus pandang.
- Semua gambar 2D di dunia (pemain, NPC, pohon, batu) berdiri tegak dengan titik tengah di kaki, bukan menghadap kamera. Kalau tidak, pohon menutupi pemain yang berdiri di depannya dan kepala pemain masuk ke tembok.

**Usulan**

- Ada tiga map: kota, plot, dan gua.
- Plot: rumah di tengah belakang, lahan di depannya, kolam di kanan, kandang di kiri, hutan dan batu di sekelilingnya, mulut gua di paling belakang, gerbang ke kota di depan.

## Aset

**Sudah fix**

- Gambar dunia memakai aset dari place demo 2.5D Roblox. Aset itu berstatus Open Use, jadi boleh dipakai di game sendiri.
- Suara dicari sendiri dari koleksi gratis di Roblox.
- Karakter dan NPC dibuat dengan AI. NPC dikerjakan dulu, karakter pemain belakangan. Prompt ada di `PROMPT-NPC.md` dan `PROMPT-KARAKTER.md`.
- Daftar lengkap aset yang dibutuhkan ada di `ASET.md`.

## Yang masih harus diputuskan

- Aset karakter.
- Susunan map plot (bab 11).
- Apakah gua dan monster tetap ada, karena konsepnya bukan RPG seperti demo.

## Referensi

- Video "How to make a 2.5D game on Roblox" (Roblox Creators): https://youtu.be/FsLTH64iWPw
- Place demo, boleh disalin: https://www.roblox.com/games/121782308419693/2-5D-Demo
- Source demo: https://github.com/Roblox/resources/tree/main/experimental/2.5d-demo

## Saran langkah pertama

1. Map plot versi awal sudah jadi dan sudah bisa dijalani (31 Desember 2026).
2. Berikutnya: mencangkul, menanam, menyiram, dan memanen di plot itu. Gambarnya sementara dulu sampai aset final ditentukan.
3. Tambahkan sistem lain satu per satu setelah versi terkecil itu enak dimainkan.
