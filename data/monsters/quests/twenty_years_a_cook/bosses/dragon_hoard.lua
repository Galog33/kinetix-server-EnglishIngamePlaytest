monster("Dragon Hoard", {
	description = "Dragon Hoard",
	health = 999999, experience = 0, speed = 0,
	outfit = { item = 5674 },
	hostile = false, reward_boss = true, pushes_items = false, pushes_creatures = false,

	boss = { number = 2466, rank = "archfoe" },

	retarget = { every = 4, chance = 4 },
	steady = 100,
	events = { "TwentyYearsACookBossDeath" },

	loot = {
		{ 3043, count = 4 }, -- Crystal coin
		{ 3035, count = 199 }, -- Platinum coin
		{ 3031, count = 384 }, -- Gold Coin
		{ 3041, chance = 31.818, count = 2 }, -- Blue Gem
		{ 32769, chance = 31.818, count = 2 }, -- White Gem
		{ 7441, chance = 27.273 }, -- ice Cube
		{ 3373, chance = 22.727 }, -- Strange Helmet
		{ 6499, chance = 22.727, count = 2 }, -- Demonic Essence
		{ 3061, chance = 22.727 }, -- Life Crystal
		{ 3037, chance = 22.727, count = 2 }, -- Yellow Gem
		{ 3392, chance = 18.182 }, -- Royal Helmet
		{ 3071, chance = 13.636 }, -- Wand of Inferno
		{ 7290, chance = 9.091 }, -- Shard
		{ 3297, chance = 9.091 }, -- Serpent Sword
		{ 10388, chance = 9.091 }, -- Drakinata
		{ 7402, chance = 9.091 }, -- Dragon Slayer
		{ 3280, chance = 9.091 }, -- Fire Sword
		{ 44603, chance = 4.545, count = 2 }, -- Guardian Gem
		{ 7430, chance = 4.545 }, -- Dragonbone Staff
		{ 44609, chance = 4.545, count = 2 }, -- Sage Gem
		{ 44605, chance = 4.545, count = 2 }, -- Lesser Marksman Gem
		{ 8057, chance = 4.545 }, -- Divine Plate
		{ 32622, chance = 4.245 }, -- Giant Amethyst
		{ 32623, chance = 3.245 }, -- Giant Topaz
		{ 10451, chance = 2.745 }, -- Jade Hat
		{ 44602, chance = 5.545, count = 2 }, -- Lesser Guardian Gem
		{ 30061, chance = 4.545 }, -- Giant Sapphire
		{ 3428, chance = 7.545 }, -- Tower Shield
		{ 44623, chance = 1.143 }, -- Arcane Dragon Robe
		{ 44621, chance = 1.427 }, -- Dauntless Dragon Scale Armor
		{ 44622, chance = 1.556 }, -- Unerring Dragon Scale Armor
		{ 44624, chance = 1.285 }, -- Mystical Dragon Robe
		{ 50264, chance = 1.285 }, -- Merudri Battle Mail
		{ 44753, chance = 0.862 }, -- Herald's Insignia
		{ 44754, chance = 0.92 }, -- Herald's Wings
	},

	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	armor = 40, defense = 40,
})
