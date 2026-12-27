monster("Ferumbras Mortal Shell", {
	description = "Ferumbras Mortal Shell",
	health = 300000, experience = 2000000, speed = 195,
	outfit = { look = 229 },
	race = "venom",
	corpse = 6078,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	flees_below = 2500,
	events = { "AscendantBossesDeath" },

	says = { "If you strike me down, I shall become more powerful than you could possibly imagine!" },
	shouts = {
		"INSECTS!",
		"I' STILL POWERFUL ENOUGH TO CRUSH YOU!",
		"I WILL MAKE ALL OF YOU SUFFER!",
		"THE POWER WAS MINE!",
	},

	loot = {
		{ 822, chance = 0.8 }, -- lightning legs
		{ 8041, chance = 0.4 }, -- greenwood coat
		{ 3029, chance = 10, count = 10 }, -- small sapphire
		{ 7416, chance = 0.8 }, -- bloody edge
		{ 7427, chance = 0.8 }, -- chaos mace
		{ 3360, chance = 0.8 }, -- golden armor
		{ 8102, chance = 0.4 }, -- emerald sword
		{ 22773, chance = 0.8 }, -- boots of homecoming
		{ 3031, count = 100 }, -- gold coin
		{ 3032, chance = 10, count = 10 }, -- small emerald
		{ 281, chance = 1 }, -- giant shimmering pearl (green)
		{ 3039, chance = 1 }, -- red gem
		{ 8040, chance = 0.3 }, -- velvet mantle
		{ 3010, chance = 1 }, -- emerald bangle
		{ 7423, chance = 0.3 }, -- skullcrusher
		{ 3033, chance = 10, count = 10 }, -- small amethyst
		{ 22764, chance = 0.8 }, -- ferumbras' staff
		{ 7422, chance = 0.8 }, -- jade hammer
		{ 3026, chance = 10, count = 5 }, -- white pearl
		{ 7418, chance = 0.6 }, -- nightmare blade
		{ 3439, chance = 0.8 }, -- phoenix shield
		{ 3420, chance = 0.8 }, -- demon shield
		{ 30146, chance = 0.15 }, -- elven parchment
		{ 3031, count = 100 }, -- gold coin
		{ 823, chance = 0.8 }, -- glacier kilt
		{ 3366, chance = 0.4 }, -- magic plate armor
		{ 22758, chance = 0.1, unique = true }, -- death gaze
		{ 7403, chance = 0.8 }, -- berserker
		{ 22866, chance = 0.5 }, -- rift bow
		{ 8098, chance = 0.3 }, -- demonwing axe
		{ 22731, chance = 3 }, -- rift tapestry
		{ 7410, chance = 0.8 }, -- queen's sceptre
		{ 3041, chance = 0.8 }, -- blue gem
		{ 3035, count = 25 }, -- platinum coin
		{ 8100, chance = 0.4 }, -- obsidian truncheon
		{ 7414, chance = 0.8 }, -- abyss hammer
		{ 5903, chance = 0.1, unique = true }, -- ferumbras' hat
		{ 22769, chance = 0.8 }, -- ferumbras' mana keg
		{ 7382, chance = 0.8 }, -- demonrage sword
		{ 3038, chance = 4 }, -- green gem
		{ 3414, chance = 0.6 }, -- mastermind shield
		{ 7435, chance = 0.8 }, -- impaler
		{ 22516, chance = 1000, count = 3 }, -- silver token
		{ 3027, chance = 10, count = 5 }, -- black pearl
		{ 3028, chance = 10, count = 10 }, -- small diamond
		{ 22771, chance = 0.8 }, -- scroll of ascension
		{ 9057, chance = 10, count = 10 }, -- small topaz
		{ 22767, chance = 0.8 }, -- ferumbras' amulet
		{ 22867, chance = 0.5 }, -- rift crossbow
		{ 8057, chance = 0.8 }, -- divine plate
		{ 3303, chance = 0.7 }, -- great axe
		{ 3422, chance = 0.1, unique = true }, -- great shield
		{ 821, chance = 0.8 }, -- magma legs
		{ 9058, chance = 0.8 }, -- gold ingot
		{ 7405, chance = 0.8 }, -- havoc blade
		{ 7411, chance = 0.4 }, -- ornamented axe
		{ 22737, chance = 3.5 }, -- folded rift carpet
	},

	resists = { energy = 65, earth = 65, fire = 65, ["life drain"] = 65, ["mana drain"] = 65, ice = 65, holy = 65, death = 65 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 200 },
		-- poison
		{ over_time = { condition = "poison", total = { 250, 520 }, every = 2 }, chance = 20, radius = 6, effect = "poison area" },
		{ "ferumbras electrify", chance = 18 },
		{ element = "mana drain", damage = { 225, 410 }, chance = 16, radius = 6, effect = "red magic" },
		{ element = "mana drain", damage = { 425, 810 }, chance = 20, radius = 9, effect = "blue magic" },
		{ element = "energy", damage = { 400, 650 }, chance = 21, radius = 9, effect = "energy hit" },
		{ element = "life drain", damage = { 200, 450 }, chance = 21, radius = 6, effect = "poff" },
		{ "ferumbras soulfire", chance = 20, range = 7 },
		{ element = "life drain", damage = { 590, 1050 }, chance = 17, length = 8, effect = "poison hit" },
	},

	armor = 100, defense = 120,
	defenses = {
		{ heals = { 600, 2490 }, chance = 23, effect = "green magic" },
		{ heals = { 20000, 35000 }, chance = 3, effect = "green magic" },
		{ hastens = { by = 0.7, lasts = 7 }, chance = 14, effect = "blue magic" },
		{ invisible = 10, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Demon", every = 1 },
	},
})
