monster("Brinebrute Inferniarch", {
	health = 32000, experience = 20300, speed = 160,
	outfit = { look = 1794 },
	race = "fire",
	corpse = 49998,
	prey = false,

	bestiary = {
		number = 2601, class = "demon", kills = { 50, 500, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Azzilon Castle Catacombs.",
	},

	steady = 80,

	shouts = { "Garrr...Garrr!" },

	loot = {
		{ "platinum coin", chance = 5, count = 40 },
		{ 36706, chance = 1.5 }, -- red gem
		{ "green crystal shard", chance = 0.9, count = 2 },
		{ "blue crystal splinter", chance = 0.3 },
		{ "ultimate health potion", chance = 1.5, count = 3 },
		{ "bloodstained scythe", chance = 0.8 },
		{ "crusader helmet", chance = 0.8 },
		{ "great spirit potion", chance = 1.5, count = 5 },
		{ "blue crystal shard", chance = 0.3, count = 2 },
		{ "green crystal splinter", chance = 0.3 },
		{ "stone skin amulet", chance = 0.5 },
		{ "demonic matter", chance = 4.761 },
		{ "gold ring", chance = 0.2 },
		{ "demon shield", chance = 0.15 },
		{ "brinebrute claw", chance = 2 },
		{ "small sapphire", chance = 1.5, count = 4 },
		{ "violet crystal shard", chance = 1.5, count = 2 },
		{ "brown crystal splinter", chance = 0.3 },
		{ "might ring", chance = 0.9 },
		{ 3098, chance = 0.9 }, -- ring of healing
		{ "giant sword", chance = 0.3 },
		{ "demonic core essence", chance = 0.1 },
		{ "mummified demon finger", chance = 0.155 },
		{ "demonrage sword", chance = 0.3 },
	},

	resists = { death = -10, earth = -10, ice = 10, energy = 15, physical = 20, ["life drain"] = 100, ["mana drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 520, 600 } },
	},

	armor = 80, defense = 15, mitigation = 2.45,
	defenses = {
		{ heals = { 100, 150 }, chance = 5, effect = "blue magic" },
	},
})
