monster("Brinebrute Inferniarch", {
	health = 32000, experience = 20300, speed = 160,
	outfit = { look = 1794 },
	race = "fire",
	corpse = 49998,

	bestiary = {
		number = 2601, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4,
		places = "Azzilon Castle Catacombs.",
	},

	steady = 80,

	shouts = { "Garrr...Garrr!" },

	loot = {
		{ "brinebrute claw", chance = 77.3 },
		{ "great spirit potion", chance = 74.7, count = 5 },
		{ "green crystal splinter", chance = 20.1 },
		{ "crystal coin", chance = 18, count = 4 },
		{ "blue crystal shard", chance = 17.7, count = 2 },
		{ "brown crystal splinter", chance = 17.2 },
		{ "blue crystal splinter", chance = 16.4 },
		{ "violet crystal shard", chance = 14.5, count = 2 },
		{ "green crystal shard", chance = 13.7, count = 2 },
		{ 36706, chance = 7.5 }, -- red gem
		{ "small sapphire", chance = 6.86, count = 4 },
		{ "ultimate health potion", chance = 5.59, count = 3 },
		{ "platinum coin", chance = 5, count = 40 },
		{ "demonic core essence", chance = 2.8 },
		{ "green gem", chance = 1.65 },
		{ "demonic matter", chance = 1.11 },
		{ "might ring", chance = 0.9 },
		{ 3098, chance = 0.9 }, -- ring of healing
		{ "bloodstained scythe", chance = 0.8 },
		{ "crusader helmet", chance = 0.8 },
		{ "stone skin amulet", chance = 0.5 },
		{ "giant sword", chance = 0.3 },
		{ "demonrage sword", chance = 0.3 },
		{ "gold ring", chance = 0.2 },
		{ "mummified demon finger", chance = 0.155 },
		{ "demon shield", chance = 0.15 },
	},

	resists = { death = -10, earth = -10, ice = 10, energy = 15, physical = 20, ["life drain"] = 100, ["mana drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 520, 600 } },
	},

	armor = 80, defense = 15, mitigation = 3.92,
	defenses = {
		{ heals = { 100, 150 }, chance = 5, effect = "blue magic" },
	},
})
