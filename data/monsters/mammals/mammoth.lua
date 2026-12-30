monster("Mammoth", {
	health = 320, experience = 160, speed = 95,
	outfit = { look = 199 },
	corpse = 6074,
	mana = 500, convinceable = true, pushes_creatures = false,

	bestiary = {
		number = 260, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Formorgar Glacier, Tyrsung, around the Barbarian Settlements, Mammoth Shearing Factory, Chyllfroest.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Troooooot!", "Hooooot-Toooooot!", "Tooooot." },

	loot = {
		{ "gold coin", chance = 90, count = 40 },
		{ "meat", chance = 39 },
		{ "ham", chance = 30, count = 3 },
		{ "tusk shield", chance = 0.5 },
		{ "mammoth whopper", chance = 2.8 },
		{ "furry club", chance = 0.5 },
		{ "thick fur", chance = 7.28 },
		{ "mammoth tusk", chance = 7.5, count = 2 },
	},

	resists = { physical = 10, earth = 20, fire = -10, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 110 } },
	},

	armor = 20, defense = 25, mitigation = 0.64,
})
