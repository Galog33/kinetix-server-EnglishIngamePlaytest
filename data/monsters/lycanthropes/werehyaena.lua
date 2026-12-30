monster("Werehyaena", {
	health = 2700, experience = 2200, speed = 120,
	outfit = { look = 1300, head = 57, body = 77, legs = 1, feet = 1 },
	corpse = 33821,

	bestiary = {
		number = 1963, class = "lycanthrope", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Darashia Wyrm Hills only during night, Hyaena Lairs.",
	},

	retarget = false,
	prefers = { nearest = 100 },

	says = { "Snarl!" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "great health potion", chance = 49.97, count = 3 },
		{ "meat", chance = 19.07 },
		{ "axe", chance = 16.81 },
		{ "knife", chance = 16.62 },
		{ "werehyaena nose", chance = 12.67 },
		{ "halberd", chance = 11.48 },
		{ "red crystal fragment", chance = 9.54 },
		{ "small enchanted amethyst", chance = 5.76, count = 5 },
		{ "life preserver", chance = 5.67 },
		{ 3039, chance = 5.59 }, -- red gem
		{ "yellow gem", chance = 5.42 },
		{ "combat knife", chance = 4.7 },
		{ "green crystal fragment", chance = 4.58 },
		{ "ratana", chance = 4.28 },
		{ "moonlight crystals", chance = 1.25 },
		{ "werehyaena talisman", chance = 0.428 },
		{ "werehyaena trophy", chance = 0.19 },
	},

	resists = { earth = 40, fire = 50, ice = -20, holy = -25 },
	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 175, 255 }, chance = 17, radius = 3, effect = "poison hit" },
		{ element = "death", damage = { 330, 370 }, chance = 15, range = 5, radius = 1, effect = "death area", missile = "large rock", aim = "target" },
		{ element = "death", damage = { 225, 275 }, chance = 13, length = 3, effect = "death area" },
	},

	armor = 36, mitigation = 1.39,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "blue magic" },
	},
})
