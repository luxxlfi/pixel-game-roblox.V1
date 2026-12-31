--!strict
-- Angka-angka yang dipakai bersama oleh server dan client. Ubah di sini kalau mau menyetel rasa gamenya.
return {
	Camera = {
		Pitch = 25, -- derajat ke bawah
		Distance = 68, -- jarak kamera dari pemain, dalam stud
		FieldOfView = 22.8,
		LookHeight = 1.9, -- kamera melihat ke tengah badan
		Smoothing = 8, -- makin besar makin cepat mengejar pemain
	},

	Character = {
		WalkSpeed = 15,
		HipHeight = 1.05,
	},

	-- Satu kotak lahan, dalam stud.
	TileSize = 4,

	Shop = {
		Reach = 10, -- jarak pemain ke NPC toko, dalam stud
		StartMoney = 50,
	},

	Farming = {
		Reach = 9, -- jarak pemain ke petak, dalam stud
		WetHours = 4, -- sekali siram tahan segini
		DryPenalty = 3, -- tanah kering tumbuh segini kali lebih lambat
		StudioSpeed = 20, -- hanya di Studio: waktu tumbuh dipercepat supaya gampang dites
	},
}
