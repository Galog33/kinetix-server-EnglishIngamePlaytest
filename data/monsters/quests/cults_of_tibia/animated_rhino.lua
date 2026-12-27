monster("Animated Stone Rhino", {
	health = 3000, experience = 1800, speed = 75,
	outfit = { look = 936 },
	corpse = 25082,
	mana = 290, pushes_items = false, pushes_creatures = false,

	retarget = false,
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Snarl!", "SNIFF!" },

	loot = {
		{ 5925, chance = 50.32 }, -- hardened bone
		{ 24388, chance = 50.32 }, -- rhino hide
		{ 24389, chance = 50.32 }, -- rhino horn
		{ 22186, chance = 50.32 }, -- raw meat
	},

	resists = { energy = 20, earth = -12, holy = 1, death = -10 },

	attacks = {
		{ "melee", skill = 10, attack = 10 },
		{ element = "physical", damage = { 0, 500 }, chance = 10, range = 7, missile = "small stone" },
	},

	armor = 10, defense = 5,
})
