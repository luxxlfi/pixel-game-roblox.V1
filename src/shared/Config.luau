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
}
