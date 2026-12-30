monster("Ferumbras Mortal Shell", {
	description = "Ferumbras Mortal Shell",
	health = 300000, experience = 2000000, speed = 195,
	outfit = { look = 229 },
	race = "venom",
	corpse = 6078,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	flees_below = 2500,

	says = { "If you strike me down, I shall become more powerful than you could possibly imagine!" },
	shouts = {
		"INSECTS!",
		"I' STILL POWERFUL ENOUGH TO CRUSH YOU!",
		"I WILL MAKE ALL OF YOU SUFFER!",
		"THE POWER WAS MINE!",
	},

	loot = {
		{ 22516, chance = 1000, count = 3 }, -- silver token
		{ 3031, count = 100 }, -- gold coin
		{ 3031, count = 100 }, -- gold coin
		{ 281, chance = 48.7 }, -- giant shimmering pearl (green)
		{ 3035, count = 25, chance = 43.9 }, -- platinum coin
		{ "soul orb", chance = 36.1 },
		{ 3010, chance = 34.4 }, -- emerald bangle
		{ 22867, chance = 27.7 }, -- rift crossbow
		{ 3026, chance = 26.8, count = 5 }, -- white pearl
		{ 3027, chance = 26.4, count = 5 }, -- black pearl
		{ "rift shield", chance = 26.2 },
		{ 9058, chance = 24.9 }, -- gold ingot
		{ 3039, chance = 24.7 }, -- red gem
		{ "rift lance", chance = 23.8 },
		{ 3032, chance = 23.4, count = 10 }, -- small emerald
		{ 22866, chance = 22.3 }, -- rift bow
		{ 9057, chance = 21.2, count = 10 }, -- small topaz
		{ 3033, chance = 19, count = 10 }, -- small amethyst
		{ 3028, chance = 18.8, count = 10 }, -- small diamond
		{ "haunted blade", chance = 18.6 },
		{ 3041, chance = 17.7 }, -- blue gem
		{ 3029, chance = 17.3, count = 10 }, -- small sapphire
		{ 822, chance = 15.4 }, -- lightning legs
		{ 3038, chance = 15.4 }, -- green gem
		{ "terra legs", chance = 13.6 },
		{ 821, chance = 12.8 }, -- magma legs
		{ 823, chance = 11.9 }, -- glacier kilt
		{ "golden legs", chance = 10.6 },
		{ 22773, chance = 10.4 }, -- boots of homecoming
		{ 22764, chance = 9.96 }, -- ferumbras' staff
		{ "spellbook of mind control", chance = 9.74 },
		{ 22769, chance = 9.74 }, -- ferumbras' mana keg
		{ 7382, chance = 9.74 }, -- demonrage sword
		{ 22771, chance = 9.52 }, -- scroll of ascension
		{ "shadow sceptre", chance = 9.09 },
		{ 3360, chance = 9.09 }, -- golden armor
		{ 3414, chance = 9.09 }, -- mastermind shield
		{ 3420, chance = 8.66 }, -- demon shield
		{ "spellbook of lost souls", chance = 7.79 },
		{ 22767, chance = 7.79 }, -- ferumbras' amulet
		{ 7427, chance = 7.36 }, -- chaos mace
		{ 7414, chance = 6.93 }, -- abyss hammer
		{ "runed sword", chance = 6.06 },
		{ 7422, chance = 5.19 }, -- jade hammer
		{ 7403, chance = 5.19 }, -- berserker
		{ "vile axe", chance = 4.76 },
		{ "spellbook of dark mysteries", chance = 4.55 },
		{ 7418, chance = 4.55 }, -- nightmare blade
		{ "spellscroll of prophecies", chance = 3.68 },
		{ 22737, chance = 3.5 }, -- folded rift carpet
		{ 22731, chance = 3 }, -- rift tapestry
		{ "hellforged axe", chance = 1.13 },
		{ 7416, chance = 0.8 }, -- bloody edge
		{ 3439, chance = 0.8 }, -- phoenix shield
		{ 7410, chance = 0.8 }, -- queen's sceptre
		{ 7435, chance = 0.8 }, -- impaler
		{ 8057, chance = 0.8 }, -- divine plate
		{ 7405, chance = 0.8 }, -- havoc blade
		{ 3303, chance = 0.7 }, -- great axe
		{ 8041, chance = 0.4 }, -- greenwood coat
		{ 8102, chance = 0.4 }, -- emerald sword
		{ 3366, chance = 0.4 }, -- magic plate armor
		{ 8100, chance = 0.4 }, -- obsidian truncheon
		{ 7411, chance = 0.4 }, -- ornamented axe
		{ 8040, chance = 0.3 }, -- velvet mantle
		{ 7423, chance = 0.3 }, -- skullcrusher
		{ 8098, chance = 0.3 }, -- demonwing axe
		{ 22758, chance = 0.1, unique = true }, -- death gaze
		{ 5903, chance = 0.1, unique = true }, -- ferumbras' hat
		{ 3422, chance = 0.1, unique = true }, -- great shield
		{ "mysterious scroll", chance = 0.08 }, -- ASSUMED(15.40): the chance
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
