monster("Feroxa3", {
	name = "Feroxa",
	description = "Feroxa",
	health = 130000, experience = 0, speed = 175,
	outfit = { look = 158, head = 57, body = 76, legs = 77, feet = 57 },
	corpse = 22089,
	boss = { number = 1149, rank = "nemesis" },
	reward_boss = true,

	retarget = { every = 2, chance = 2 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 16119, chance = 10, count = 5 }, -- blue crystal shard
		{ 16120, chance = 10, count = 5 }, -- violet crystal shard
		{ 16124, chance = 10, count = 5 }, -- blue crystal splinter
		{ 3041, chance = 2.5 }, -- blue gem
		{ 3039, chance = 2.5 }, -- red gem
		{ 3079, chance = 1.5 }, -- boots of haste
		{ 3035, count = 50 }, -- platinum coin
		{ 7643, chance = 10, count = 5 }, -- ultimate health potion
		{ 238, chance = 10, count = 5 }, -- great mana potion
		{ 239, chance = 10, count = 5 }, -- great health potion
		{ 22062, chance = 10, unique = true }, -- werewolf helmet
		{ 22060, chance = 1.5 }, -- werewolf amulet
		{ 22084, chance = 1.5 }, -- wolf backpack
		{ 7436, chance = 1.5 }, -- angelic axe
		{ 7419, chance = 1.5 }, -- dreaded cleaver
		{ 22085, chance = 1.5 }, -- fur armor
		{ 22086, chance = 1.5 }, -- badger boots
		{ 22104, chance = 12 }, -- trophy of feroxa
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1400, 1800 } },
		{ element = "death", damage = { 700, 1250 }, chance = 20, radius = 6, effect = "death area" },
		{ element = "mana drain", damage = { 700, 1250 }, chance = 20, length = 9, effect = "blue magic" },
		{ element = "physical", damage = { 700, 1250 }, chance = 20, range = 6, effect = "explosion", missile = "arrow" },
	},

	armor = 50, defense = 55,
	defenses = {
		{ hastens = { by = 1.25, lasts = 10 }, chance = 12, effect = "red magic" },
		{ "feroxa summon", chance = 20 },
	},
})
