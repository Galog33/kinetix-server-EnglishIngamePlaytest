-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Moonspawn Oozecrown", {
	health = 9200, experience = 7320, speed = 162,
	outfit = { look = 1971 },
	race = "venom",
	corpse = 54443,

	bestiary = {
		number = 2852, class = "plant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Funghus Bog - Sapful Plains.",
	},

	says = { "<Blrrrpp>", "<Pffshhht>", "<Shlooom>" },

	loot = {
		{ 3035, chance = 78.45, count = 28 }, -- platinum coin
		{ "mushroom pie", chance = 9.12 },
		{ "moonspawn tentacle", chance = 6.08 },
		{ "dark mushroom", chance = 4.97 },
		{ "wand of decay", chance = 2.62 },
		{ "yellow gem", chance = 1.8 },
		{ "magic sulphur", chance = 0.55 },
		{ "lunar staff", chance = 0.41 },
		{ "moonstone", chance = 0.14 },
		{ "mushroom backpack", chance = 0.14 },
		{ "mycological bow", chance = 0.14 },
	},

	resists = { physical = -5, energy = 5, earth = 18, fire = -8, ice = -6, holy = -6, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 650 } },
		{ element = "earth", damage = { 400, 1000 }, chance = 14, radius = 4, effect = "green rings" },
		{ element = "death", damage = { 380, 720 }, chance = 14, length = 5, spread = 3, effect = "death area" },
		{ element = "earth", damage = { 350, 650 }, chance = 12, range = 7, radius = 3, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 75, defense = 75, mitigation = 3.45,
})
