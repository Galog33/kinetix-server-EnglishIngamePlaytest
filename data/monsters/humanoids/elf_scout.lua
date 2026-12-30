monster("Elf Scout", {
	health = 160, experience = 75, speed = 110,
	outfit = { look = 64 },
	corpse = 6012,
	mana = 360, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 64, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Yalahar Foreigner Quarter, Shadowthorn, northwest of Ab'Dendriel, north and west of Mount Sternum, Hellgate, Maze of Lost Souls, near Knightwatch Tower in the Plains of Havoc. Two may also spawn when a Desperate White Deer or an Enraged White Deer is killed.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Tha'shi Ab'Dendriel!",
		"Evicor guide my arrow!",
		"Your existence will end here!",
		"Feel the sting of my arrows!",
		"Thy blood will quench the soil's thirst!",
	},

	loot = {
		{ "waterskin", chance = 1.35 },
		{ "gold coin", chance = 75, count = 25 },
		{ "bow", chance = 4 },
		{ "arrow", chance = 30.71, count = 12 },
		{ "poison arrow", chance = 15.4, count = 4 },
		{ "sandals", chance = 1.18 },
		{ "grapes", chance = 17.75 },
		{ 5921, chance = 1.13 }, -- heaven blossom
		{ "elvish bow", chance = 0.14 },
		{ "elvish talisman", chance = 5.2 },
		{ "elven scouting glass", chance = 9.75 },
	},

	resists = { holy = 20, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "physical", damage = { 0, 80 }, chance = 15, range = 7, missile = "arrow" },
	},

	armor = 7, defense = 10, mitigation = 0.72,
})
