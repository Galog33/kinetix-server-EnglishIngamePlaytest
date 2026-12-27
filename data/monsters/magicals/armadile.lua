monster("Armadile", {
	health = 3800, experience = 3200, speed = 220,
	outfit = { look = 487 },
	race = "undead",
	corpse = 15868,
	pushes_items = false,

	bestiary = {
		number = 880, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Warzone 1.",
	},

	avoids = { "fire", "energy" },

	says = { "Creak!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "gold coin", count = 98 },
		{ "platinum coin", chance = 95, count = 7 },
		{ 3053, chance = 1 }, -- time ring
		{ "tower shield", chance = 0.62 },
		{ "titan axe", chance = 1.54 },
		{ "jade conical hat", chance = 1.15 },
		{ "bonebreaker", chance = 1.15 },
		{ "strong health potion", chance = 14.285, count = 2 },
		{ "strong mana potion", chance = 15, count = 2 },
		{ "great mana potion", chance = 15.92, count = 2 },
		{ "great health potion", chance = 15, count = 2 },
		{ "mana potion", chance = 14.285, count = 3 },
		{ "terra boots", chance = 2.85 },
		{ "crystalline armor", chance = 0.23 },
		{ "battle stone", chance = 12.46 },
		{ 12600, chance = 6 }, -- coal
		{ "green crystal splinter", chance = 3.92, count = 2 },
		{ "green crystal fragment", chance = 5.69, count = 2 },
		{ "crystalline spikes", chance = 14.54 },
		{ "drill bolt", chance = 7.692, count = 5 },
		{ "envenomed arrow", chance = 10.23, count = 10 },
	},

	resists = { physical = 5, energy = 15, earth = 100, ice = 15, holy = 15, death = 45 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ drunk = 5, chance = 10, radius = 4, effect = "fire area", aim = "target" },
		{ over_time = { condition = "poison", total = { 200, 400 }, every = 2 }, chance = 15, radius = 4, effect = "poison area" },
	},

	armor = 66, defense = 25, mitigation = 1.96,
})
