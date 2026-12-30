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
		{ "goosebump leather", chance = 15.58 },
		{ "great health potion", chance = 14.25 },
		{ "brown mushroom", chance = 13.3, count = 2 },
		{ "pool of chitinous glue", chance = 13.3 },
		{ "great mana potion", chance = 11.875 },
		{ 20029, chance = 5.35 }, -- broken dream
		{ "beastslayer axe", chance = 4.047 },
		{ "mercenary sword", chance = 2.375 },
		{ "underworld rod", chance = 1.71 },
		{ "crown shield", chance = 1.615 },
		{ "wand of starstorm", chance = 1.58 },
		{ "spiked squelcher", chance = 1.36 },
		{ "fire sword", chance = 1.178 },
		{ "butcher's axe", chance = 0.681 },
		{ "onyx flail", chance = 0.573 },
		{ "tower shield", chance = 0.522 },
		{ "cluster of solace", chance = 0.433 },
		{ "steel boots", chance = 0.155 },
	},

	resists = { physical = 5, energy = -3, earth = 100, fire = 85, ice = 15, death = 22 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ drunk = 5, chance = 10, length = 4, effect = "green magic" },
		{ slows = { by = 0.7, lasts = 15 }, chance = 15, radius = 4, effect = "stun", missile = "whirling club", aim = "target" },
		{ element = "physical", damage = { 0, 110 }, chance = 15, radius = 4, effect = "hit area" },
		{ element = "physical", damage = { 0, 200 }, chance = 15, radius = 1, missile = "sniper arrow", aim = "target" },
		{ element = "fire", damage = { 200, 350 }, chance = 10, radius = 1, effect = "fire attack", missile = "fire", aim = "target" },
	},

	armor = 74, defense = 30, mitigation = 3.5,
})
