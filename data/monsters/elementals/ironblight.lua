monster("Ironblight", {
	health = 6600, experience = 5400, speed = 143,
	outfit = { look = 498 },
	race = "undead",
	corpse = 16079,

	bestiary = {
		number = 890, class = "elemental", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Warzone 3.",
	},

	flees_below = 260, steady = 70,
	avoids = { "energy" },

	says = { "Yowl!", "Clonk!" },

	loot = {
		{ "gold coin", count = 199 },
		{ "small emerald", chance = 10.89, count = 3 },
		{ "small amethyst", chance = 15.02, count = 3 },
		{ "platinum coin", count = 8 },
		{ 3039, chance = 3.51 }, -- red gem
		{ "blue gem", chance = 0.48 },
		{ "epee", chance = 0.48 },
		{ "magic sulphur", chance = 0.83 },
		{ "sapphire hammer", chance = 0.48 },
		{ "great mana potion", chance = 17.64 },
		{ "terra legs", chance = 1.11 },
		{ "ultimate health potion", chance = 18.33 },
		{ "composite hornbow", chance = 0.21 },
		{ "springsprout rod", chance = 1.72 },
		{ "crystal of balance", chance = 4.48 },
		{ "crystal of power", chance = 2.48 },
		{ "war crystal", chance = 21.23 },
		{ "shiny stone", chance = 15.23 },
		{ "jade hat", chance = 0.21 },
		{ "glacial rod", chance = 0.96 },
		{ "green crystal shard", chance = 5.72 },
		{ "brown crystal splinter", chance = 12.61, count = 2 },
		{ "red crystal fragment", chance = 10.54 },
		{ "crystalline spikes", chance = 18.4 },
	},

	resists = { physical = 15, energy = 25, earth = 100, fire = 60, ice = 20, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		-- poison
		{ over_time = { condition = "poison", total = { 460, 480 }, every = 2 }, chance = 10, radius = 6, effect = "poison area", missile = "poison" },
		{ element = "ice", damage = { 260, 350 }, chance = 15, length = 7, effect = "ice attack", missile = "ice" },
		{ element = "earth", damage = { 180, 250 }, chance = 20, radius = 2, effect = "big plants", missile = "green star", aim = "target" },
		{ slows = { by = 0.8, lasts = 30 }, chance = 10, length = 5, effect = "blocked hit" },
	},

	armor = 84, defense = 35, mitigation = 2.4,
	defenses = {
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},
})
