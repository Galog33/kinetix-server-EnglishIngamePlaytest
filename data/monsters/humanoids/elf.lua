monster("Elf", {
	health = 100, experience = 42, speed = 95,
	outfit = { look = 62 },
	corpse = 6003,
	mana = 320, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 62, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Yalahar Foreigner Quarter and Trade Quarter, Maze of Lost Souls, Orc Fort (unreachable), Hellgate, Shadowthorn, Ab'Dendriel elf caves, Elvenbane, north of Thais.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"Death to the Defilers!",
		"You are not welcome here.",
		"Flee as long as you can.",
		"Bahaha aka!",
		"Ulathil beia Thratha!",
	},

	loot = {
		{ "gold coin", chance = 44, count = 30 },
		{ "longsword", chance = 10.8 },
		{ "studded helmet", chance = 13.5 },
		{ "studded armor", chance = 8.96 },
		{ "plate shield", chance = 9.3 },
		{ "arrow", chance = 7.06, count = 3 },
		{ "leather boots", chance = 11.41 },
		{ 5921, chance = 0.94 }, -- heaven blossom
		{ "plum", chance = 20, count = 2 },
		{ "elvish talisman", chance = 2.1 },
	},

	resists = { holy = 20, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "physical", damage = { 0, 25 }, chance = 10, range = 7, missile = "arrow" },
	},

	armor = 6, defense = 10, mitigation = 0.48,
})
