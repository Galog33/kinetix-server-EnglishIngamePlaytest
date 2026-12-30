monster("Feroxa", {
	description = "Feroxa",
	health = 100000, experience = 0, speed = 175,
	outfit = { look = 158, head = 57, body = 76, legs = 77, feet = 57 },

	boss = { number = 1149, rank = "nemesis" },

	retarget = { every = 2, chance = 2 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "platinum coin", chance = 82, count = 20 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 75 }, -- ASSUMED(15.40): the chance
		{ "great spirit potion", chance = 21 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15, count = 5 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13, count = 2 }, -- ASSUMED(15.40): the chance
		{ 22104, chance = 12 }, -- trophy of feroxa. ASSUMED(15.40): the chance
		{ "werewolf helmet", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "great health potion", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "small amethyst", chance = 8.8 }, -- ASSUMED(15.40): the chance
		{ "brown crystal splinter", chance = 8.5 }, -- ASSUMED(15.40): the chance
		{ "small topaz", chance = 8 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8 }, -- ASSUMED(15.40): the chance
		{ "red crystal fragment", chance = 7.6 }, -- ASSUMED(15.40): the chance
		{ "blue crystal splinter", chance = 7.5 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.1 }, -- ASSUMED(15.40): the chance
		{ "green crystal splinter", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 6.9, count = 5 }, -- ASSUMED(15.40): the chance
		{ "green crystal shard", chance = 6.2 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "blue crystal shard", chance = 5.7, count = 5 }, -- ASSUMED(15.40): the chance
		{ "violet crystal shard", chance = 5.6 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5.1 }, -- ASSUMED(15.40): the chance
		{ "moonlight rod", chance = 3.5 }, -- ASSUMED(15.40): the chance
		{ "moonlight crystals", chance = 2.5, count = 6 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "wand of voodoo", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "underworld rod", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "glorious axe", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "boots of haste", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "angelic axe", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "badger boots", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "fur armor", chance = 1.2 }, -- ASSUMED(15.40): the chance
		{ "dreaded cleaver", chance = 0.96 }, -- ASSUMED(15.40): the chance
		{ "epee", chance = 0.7 }, -- ASSUMED(15.40): the chance
		{ "bonebreaker", chance = 0.5 }, -- ASSUMED(15.40): the chance
		{ "skullcracker armor", chance = 0.4 }, -- ASSUMED(15.40): the chance
		{ "werewolf amulet", chance = 0.4 }, -- ASSUMED(15.40): the chance
		{ "wolf backpack", chance = 0.17 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -5, holy = -10 }, -- told by players (TibiaWiki)
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1400, 1800 } },
		{ element = "death", damage = { 700, 1250 }, chance = 20, radius = 6, effect = "death area" },
		{ element = "mana drain", damage = { 700, 1250 }, chance = 20, radius = 5, effect = "ice tornado", aim = "target" },
		{ element = "earth", damage = { 700, 1250 }, chance = 20, range = 6, effect = "explosion", missile = "arrow" },
	},

	armor = 50, defense = 55,
	defenses = {
		{ hastens = { by = 1.25, lasts = 10 }, chance = 12, effect = "thunder" },
		{ "feroxa summon", chance = 20 },
	},
})
