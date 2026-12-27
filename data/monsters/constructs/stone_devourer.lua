monster("Stone Devourer", {
	health = 4200, experience = 2900, speed = 150,
	outfit = { look = 486 },
	race = "undead",
	corpse = 15865,
	pushes_creatures = false,

	bestiary = {
		number = 879, class = "construct", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Warzone 1.",
	},

	flees_below = 1, steady = 80,

	says = { "Rumble!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", chance = 92, count = 7 },
		{ "stone skin amulet", chance = 2.27 },
		{ 3097, chance = 2.84 }, -- dwarven ring
		{ "giant sword", chance = 0.57 },
		{ "crystal mace", chance = 0.85 },
		{ "war axe", chance = 0.92 },
		{ "sapphire hammer", chance = 1.49 },
		{ "spiked squelcher", chance = 1.49 },
		{ "glorious axe", chance = 3.34 },
		{ "strong health potion", chance = 13.84, count = 2 },
		{ "strong mana potion", chance = 14.9, count = 2 },
		{ "great mana potion", chance = 15.61, count = 2 },
		{ "mana potion", chance = 15.05, count = 2 },
		{ "ultimate health potion", chance = 14.41 },
		{ 12600, chance = 11.36 }, -- coal
		{ "ancient stone", chance = 12.85 },
		{ "crystalline arrow", chance = 9.94, count = 10 },
		{ "green crystal splinter", chance = 6.96 },
		{ "cyan crystal fragment", chance = 6.81 },
		{ "stone nose", chance = 18.679 },
		{ "crystalline spikes", chance = 16.32 },
	},

	resists = { physical = 10, energy = 30, earth = 100, fire = -5, ice = 30, holy = 30, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 990 } },
		{ element = "earth", damage = { 230, 460 }, chance = 15, range = 7, effect = "stones", missile = "small earth" },
		{ element = "physical", damage = { 0, 650 }, chance = 15, range = 7, missile = "large rock" },
		{ element = "life drain", damage = { 150, 260 }, chance = 15, length = 5, effect = "stones" },
	},

	armor = 75, defense = 35, mitigation = 2.31,
})
