monster("Feroxa", {
	description = "Feroxa",
	health = 100000, experience = 0, speed = 175,
	outfit = { look = 158, head = 57, body = 76, legs = 77, feet = 57 },

	boss = { number = 1149, rank = "nemesis" },

	retarget = { every = 2, chance = 2 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	-- TibiaWiki, from 60 bodies.
	loot = {
		{ "moonlight crystals", chance = 100, count = 9 },
		{ "platinum coin", chance = 100, count = 32 },
		{ "great mana potion", chance = 68, count = 10 },
		{ "small diamond", chance = 65, count = 5 },
		{ "violet crystal shard", chance = 63, count = 3 },
		{ "ultimate health potion", chance = 63, count = 9 },
		{ "small ruby", chance = 58, count = 8 },
		{ "red crystal fragment", chance = 53 },
		{ "great health potion", chance = 53, count = 9 },
		{ 3039, chance = 45 }, -- red gem
		{ "blue gem", chance = 45 },
		{ 22104, chance = 30 }, -- trophy of feroxa
		{ "gold coin", chance = 25, count = 381 },
		{ "blue crystal shard", chance = 23, count = 9 },
		{ "blue crystal splinter", chance = 22, count = 9 },
		{ "wereboar loincloth", chance = 13.3 },
		{ "great spirit potion", chance = 13.3, count = 8 },
		{ "brown crystal splinter", chance = 13.3, count = 8 },
		{ "small sapphire", chance = 11.7, count = 9 },
		{ "green crystal splinter", chance = 11.7, count = 9 },
		{ "fur armor", chance = 11.7 },
		{ "badger boots", chance = 11.7 },
		{ "wand of voodoo", chance = 10 },
		{ "small topaz", chance = 10, count = 8 },
		{ "green crystal shard", chance = 10, count = 9 },
		{ "moonlight rod", chance = 8.3 },
		{ "werewolf amulet", chance = 8.3 },
		{ "dreaded cleaver", chance = 6.7 },
		{ "small amethyst", chance = 6.7, count = 8 },
		{ "underworld rod", chance = 6.7 },
		{ "wolf backpack", chance = 5 },
		{ "werewolf helmet", chance = 5 },
		{ "bonebreaker", chance = 5 },
		{ "angelic axe", chance = 3.3 },
		{ "glorious axe", chance = 3.3 },
		{ "boots of haste", chance = 3.3 },
		{ "relic sword", chance = 1.7 },
		{ "epee", chance = 1.7 },
		{ "small emerald", chance = 1.7, count = 3 },
		{ "stone skin amulet", chance = 1.7 },
		{ "skullcracker armor", chance = 0.4 }, -- ASSUMED(15.40): the chance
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
