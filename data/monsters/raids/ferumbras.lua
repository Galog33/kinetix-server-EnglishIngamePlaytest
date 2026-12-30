monster("Ferumbras", {
	description = "Ferumbras",
	health = 90000, experience = 12000, speed = 160,
	outfit = { look = 229 },
	race = "venom",
	corpse = 6078,
	reward_boss = true,

	boss = { number = 231, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	distance = 2, flees_below = 2500,

	says = {
		"I returned from death and you dream about defeating me?",
		"Witness the first seconds of my eternal world domination!",
		"Even in my weakened state I will crush you all!",
	},
	shouts = { "NO ONE WILL STOP ME THIS TIME!", "THE POWER IS MINE!" },

	loot = {
		{ 5903, unique = true }, -- ferumbras' hat
		{ 3031, chance = 98, count = 184 }, -- gold coin
		{ 9058, chance = 75, count = 2 }, -- gold ingot
		{ 3422, chance = 26, unique = true }, -- great shield
		{ 8075, chance = 26 }, -- spellbook of lost souls
		{ 3360, chance = 24 }, -- golden armor
		{ 3364, chance = 22 }, -- golden legs
		{ 8074, chance = 22 }, -- spellbook of mind control
		{ 8040, chance = 22 }, -- velvet mantle
		{ "black pearl", chance = 21.7, count = 42 },
		{ 3420, chance = 20 }, -- demon shield
		{ 8057, chance = 20 }, -- divine plate
		{ 821, chance = 20 }, -- magma legs
		{ 3442, chance = 20 }, -- tempest shield
		{ 3010, chance = 18 }, -- emerald bangle
		{ 823, chance = 18 }, -- glacier kilt
		{ 822, chance = 18 }, -- lightning legs
		{ 3439, chance = 18 }, -- phoenix shield
		{ 8090, chance = 18 }, -- spellbook of dark mysteries
		{ 812, chance = 18 }, -- terra legs
		{ 8102, chance = 16 }, -- emerald sword
		{ 7405, chance = 16 }, -- havoc blade
		{ 7451, chance = 16 }, -- shadow sceptre
		{ 3032, chance = 16, count = 100 }, -- small emerald
		{ "small diamond", chance = 15.4, count = 90 },
		{ "teddy bear", chance = 14 }, -- ASSUMED(15.40): the chance
		{ 281, chance = 14, count = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 14, count = 5 }, -- giant shimmering pearl (brown)
		{ 3366, chance = 14 }, -- magic plate armor
		{ 3414, chance = 14 }, -- mastermind shield
		{ 7417, chance = 14 }, -- runed sword
		{ 8076, chance = 14 }, -- spellscroll of prophecies
		{ 7427, chance = 12 }, -- chaos mace
		{ 8098, chance = 12 }, -- demonwing axe
		{ 8041, chance = 12 }, -- greenwood coat
		{ 3029, chance = 12, count = 98 }, -- small sapphire
		{ 3026, chance = 12, count = 88 }, -- white pearl
		{ 7407, chance = 10 }, -- haunted blade
		{ 8096, chance = 10 }, -- hellforged axe
		{ 7411, chance = 10 }, -- ornamented axe
		{ 3033, chance = 10, count = 54 }, -- small amethyst
		{ 9057, chance = 10, count = 87 }, -- small topaz
		{ "red tome", chance = 9.2 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 8.39 }, -- red gem
		{ 7382, chance = 8 }, -- demonrage sword
		{ 7422, chance = 8 }, -- jade hammer
		{ 3035, chance = 8, count = 58 }, -- platinum coin
		{ 7423, chance = 8 }, -- skullcrusher
		{ 5944, chance = 8, count = 9 }, -- soul orb
		{ "small ruby", chance = 7.1, count = 49 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 6.99 },
		{ "double axe", chance = 6.4 }, -- ASSUMED(15.40): the chance
		{ "mind stone", chance = 6.4 }, -- ASSUMED(15.40): the chance
		{ "devil helmet", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "talon", chance = 5.8 }, -- ASSUMED(15.40): the chance
		{ "snakebite rod", chance = 5 }, -- ASSUMED(15.40): the chance
		{ 3051, chance = 4.5 }, -- energy ring. ASSUMED(15.40): the chance
		{ "green gem", chance = 4 },
		{ "two handed sword", chance = 3.1 }, -- ASSUMED(15.40): the chance
		{ "fire axe", chance = 3.1 }, -- ASSUMED(15.40): the chance
		{ "queen's sceptre", chance = 3 }, -- ASSUMED(15.40): the chance
		{ "necrotic rod", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "silver amulet", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "bloody edge", chance = 2.1 },
		{ "berserker", chance = 2 },
		{ "boots of haste", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ 3007, chance = 1.5 }, -- crystal ring. ASSUMED(15.40): the chance
		{ "gold ring", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "nightmare blade", chance = 1.4 },
		{ "vile axe", chance = 1.2 }, -- ASSUMED(15.40): the chance
		{ "platinum amulet", chance = 0.85 }, -- ASSUMED(15.40): the chance
		{ "abyss hammer", chance = 0.8 }, -- ASSUMED(15.40): the chance
		{ "obsidian truncheon", chance = 0.699 },
		{ "great axe", chance = 0.1 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = 90, earth = 90, fire = 90, ["life drain"] = 100, ice = 20, holy = 20, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "mana drain", damage = { 500, 700 }, chance = 20, range = 7, effect = "red magic" },
		{ element = "life drain", damage = { 300, 450 }, chance = 25, length = 8, effect = "poison hit" },
		{ element = "life drain", damage = { 450, 500 }, chance = 21, radius = 6, effect = "poff" },
		-- poison
		{ over_time = { condition = "poison", total = { 20, 40 }, every = 2 }, chance = 15, range = 7, missile = "poison" },
		{ element = "life drain", damage = { 900, 1000 }, chance = 15, range = 4, radius = 3, effect = "blood" },
		-- energy damage
		{ over_time = { condition = "energy", total = { 300, 400 }, every = 2 }, chance = 18, radius = 6, effect = "energy hit" },
		-- fire
		{ over_time = { condition = "fire", total = { 500, 600 }, every = 3 }, every = 3, chance = 20, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 100, defense = 120,
	defenses = {
		{ heals = { 900, 1500 }, chance = 10, effect = "green magic" },
		{ invisible = 10, every = 4, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Demon", every = 3, chance = 12 },
	},
})
