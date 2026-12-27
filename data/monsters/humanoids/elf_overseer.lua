monster("Elf Overseer", {
	health = 220, experience = 200, speed = 110,
	outfit = { look = 159, head = 57, body = 95, legs = 114, feet = 116 },
	corpse = 6011,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 741, class = "humanoid", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Shadowthorn",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = {
		"I'll bring balance upon you!",
		"Vihil Ealuel!",
		"For the Daughter of the Stars!",
		"Tha'shi Cenath!",
		"Feel my wrath!",
	},

	loot = {
		{ 2815, chance = 31 }, -- scroll
		{ "candlestick", chance = 2.1 },
		{ "gold coin", chance = 37, count = 47 },
		{ "yellow gem", chance = 0.05 },
		{ "life crystal", chance = 0.97 },
		{ "wand of cosmic energy", chance = 1.16 },
		{ "elven amulet", chance = 1.999 },
		{ "blank rune", chance = 18 },
		{ "arrow", chance = 6, count = 3 },
		{ 3509, chance = 1 }, -- inkwell
		{ "sandals", chance = 0.95 },
		{ "green tunic", chance = 7 },
		{ "melon", chance = 22 },
		{ "bread", chance = 14 },
		{ "grave flower", chance = 0.88 },
		{ "sling herb", chance = 5 },
		{ "holy orchid", chance = 2.1 },
		{ "strong mana potion", chance = 3 },
		{ "health potion", chance = 4 },
		{ "elvish talisman", chance = 10 },
		{ "elven astral observer", chance = 7.71 },
	},

	resists = { energy = 20, fire = 50, holy = -10, death = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 94 } },
		{ element = "physical", damage = { 0, 120 }, chance = 10, range = 7, missile = "arrow" },
		{ element = "energy", damage = { 80, 100 }, chance = 10, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "death", damage = { 120, 135 }, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 15, defense = 15, mitigation = 0.51,
	defenses = {
		{ heals = { 40, 60 }, chance = 15, effect = "blue magic" },
	},
})
