monster("Ancient Spawn of Morgathla", {
	description = "Ancient Spawn Of Morgathla",
	health = 900000, experience = 70000, speed = 135,
	outfit = { look = 1055 },
	corpse = 21004,
	reward_boss = true,

	boss = { number = 1551, rank = "archfoe" },

	retarget = { every = 2, chance = 4 },

	loot = {
		{ "scarab pincers" },
		{ 3098 }, -- ring of healing
		{ "mastermind potion", count = { 4, 4 } },
		{ 3031, count = 198 }, -- gold coin
		{ "daramian waraxe", chance = 76.8 },
		{ "green crystal shard", chance = 72.6, count = { 6, 6 } },
		{ 3035, chance = 67.61, count = 3 }, -- platinum coin
		{ "springsprout rod", chance = 67.4 },
		{ "ancient stone", chance = 67.4, count = { 3, 3 } },
		{ "blue crystal shard", chance = 64.2, count = { 6, 6 } },
		{ "violet crystal shard", chance = 61.1, count = { 6, 6 } },
		{ "ultimate health potion", chance = 57.9, count = { 12, 24 } },
		{ "gold token", chance = 56.8 },
		{ "onyx chip", chance = 56.8, count = { 3, 3 } },
		{ "great spirit potion", chance = 48.4, count = { 12, 24 } },
		{ "silver token", chance = 44.2 },
		{ "scarab coin", chance = 40, count = { 50, 50 } },
		{ "magic sulphur", chance = 29.5 },
		{ "huge chunk of crude iron", chance = 28.4, count = { 6, 6 } },
		{ "luminous orb", chance = 27.4 },
		{ "green gem", chance = 21.1 },
		{ "small diamond", chance = 20, count = { 20, 20 } },
		{ "blue gem", chance = 20, count = { 2, 2 } },
		{ "scarab amulet", chance = 18.9 },
		{ "yellow gem", chance = 17.9, count = { 2, 2 } },
		{ "crystal coin", chance = 16.8 },
		{ "underworld rod", chance = 15.8 },
		{ "small emerald", chance = 15.8, count = { 20, 20 } },
		{ 281, chance = 15.8, count = { 2, 2 } }, -- giant shimmering pearl
		{ 5878, chance = 14.71 }, -- minotaur leather
		{ "small amethyst", chance = 14.7, count = { 20, 20 } },
		{ 21201, chance = 13.16 }, -- execowtioner mask
		{ 3039, chance = 12.6, count = { 2, 2 } }, -- red gem
		{ 3046, chance = 11.5 }, -- magic light wand
		{ 239, chance = 11.48 }, -- great health potion
		{ "djinn blade", chance = 10.5 },
		{ "bonebreaker", chance = 10.5 },
		{ "scarab shield", chance = 10.4 },
		{ 238, chance = 10.06 }, -- great mana potion
		{ "terra hood", chance = 8.89 },
		{ 3577, chance = 7.23 }, -- meat
		{ 11472, chance = 6.58, count = 2 }, -- minotaur horn
		{ 3025, chance = 6.3 }, -- ancient amulet
		{ "violet gem", chance = 5.93 },
		{ 9057, chance = 5.81, count = 2 }, -- small topaz
		{ "depth claws", chance = 5.26 },
		{ 3030, chance = 4.52, count = 2 }, -- small ruby
		{ "plan for a makeshift armour", chance = 3.43 },
		{ "terra legs", chance = 3.33 },
		{ 5911, chance = 3.23 }, -- red piece of cloth
		{ "warrior's shield", chance = 2.59 },
		{ "crude wood planks", chance = 2.59 },
		{ "tinged pot", chance = 2.22 },
		{ "depth scutum", chance = 2.14 },
		{ "maxilla maximus", chance = 2.14 },
		{ "demonrage sword", chance = 2.11 },
		{ "terra mantle", chance = 1.48 },
		{ 21176, chance = 1.42 }, -- execowtioner axe
		{ "ravager's axe", chance = 1.05 },
		{ "candle stump", chance = 1.05 },
		{ "oriental shoes", chance = 1.05 },
		{ "enchanted chicken wing", chance = 1.05 },
		{ 7412, chance = 0.9 }, -- butcher's axe
		{ 3381, chance = 0.77 }, -- crown armor
		{ 3318, chance = 0.77 }, -- knight axe
		{ 7401, chance = 0.52 }, -- minotaur trophy
		{ 9058, chance = 0.39 }, -- gold ingot
		{ 7413, chance = 0.39 }, -- titan axe
		{ "heart of the mountain", chance = 0.19 }, -- ASSUMED(15.40): the chance
		{ "earthborn titan armor", chance = 0.19 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 80 },
		{ element = "life drain", damage = { 135, 280 }, chance = 8, range = 7, radius = 5, effect = "hit area", missile = "whirling axe", aim = "target" },
		{ element = "physical", damage = { 90, 200 }, chance = 8, range = 7, effect = "explosion", missile = "whirling axe" },
	},

	armor = 190, defense = 190,
})
