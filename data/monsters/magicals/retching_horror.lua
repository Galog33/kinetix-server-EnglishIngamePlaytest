monster("Retching Horror", {
	health = 5300, experience = 4100, speed = 180,
	outfit = { look = 588 },
	race = "fire",
	corpse = 20174,

	bestiary = {
		number = 1018, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "All over the surface of Upper Roshamuul and Nightmare Isles.",
	},

	avoids = { "fire", "energy" },

	says = { "Wait for us, little maggot...", "We will devour you...", "My little beetles, go forth, eat, feast!" },

	loot = {
		{ "gold coin", chance = 95, count = 100 },
		{ "platinum coin", chance = 95, count = 9 },
		{ "fire sword", chance = 1.178 },
		{ "crown shield", chance = 1.615 },
		{ "tower shield", chance = 0.522 },
		{ "brown mushroom", chance = 13.3, count = 2 },
		{ "beastslayer axe", chance = 4.047 },
		{ "mercenary sword", chance = 2.375 },
		{ "spiked squelcher", chance = 0.39 },
		{ "great mana potion", chance = 11.875 },
		{ "great health potion", chance = 14.25 },
		{ "underworld rod", chance = 1.71 },
		{ "wand of starstorm", chance = 0.912 },
		{ 20029, chance = 3.515 }, -- broken dream
		{ "goosebump leather", chance = 15.58 },
		{ "pool of chitinous glue", chance = 13.3 },
	},

	resists = { physical = 5, energy = -3, earth = 100, fire = 85, ice = 15, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ drunk = 5, chance = 10, length = 4, effect = "green magic" },
		{ slows = { by = 0.7, lasts = 15 }, chance = 15, radius = 4, effect = "stun", missile = "whirling club", aim = "target" },
		{ element = "physical", damage = { 0, 110 }, chance = 15, radius = 4, effect = "hit area" },
		{ element = "physical", damage = { 0, 200 }, chance = 15, radius = 1, missile = "sniper arrow", aim = "target" },
		{ element = "fire", damage = { 200, 350 }, chance = 10, radius = 1, effect = "fire attack", missile = "fire", aim = "target" },
	},

	armor = 30, defense = 30,
})
