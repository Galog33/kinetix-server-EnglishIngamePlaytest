monster("Hellgorak", {
	description = "Hellgorak",
	health = 25850, experience = 10000, speed = 165,
	outfit = { look = 12, head = 19, body = 77, legs = 3, feet = 80 },
	corpse = 6068,

	boss = { number = 403, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	steady = 85,

	says = {
		"I'll sacrifice yours souls to seven!",
		"I'm bad news for you mortals!",
		"No man can defeat me!",
		"Your puny skills are no match for me.",
		"I smell your fear.",
		"Delicious!",
	},

	loot = {
		{ "demonic essence" },
		{ 3031, count = 200 }, -- gold coin
		{ 8899, chance = 49.92 }, -- slightly rusted legs
		{ 7643, chance = 41.75, count = 2 }, -- ultimate health potion
		{ 8073, chance = 31.01 }, -- spellbook of warding
		{ 8896, chance = 30.56 }, -- slightly rusted armor
		{ 3344, chance = 29.95 }, -- beastslayer axe
		{ 3035, chance = 21.79, count = 30 }, -- platinum coin
		{ 7642, chance = 21.18 }, -- great spirit potion
		{ 239, chance = 20.57 }, -- great health potion
		{ 3381, chance = 19.67 }, -- crown armor
		{ 238, chance = 16.19 }, -- great mana potion
		{ 3027, chance = 14.07, count = 25 }, -- black pearl
		{ 3026, chance = 13.92, count = 25 }, -- white pearl
		{ 3030, chance = 13.01, count = 25 }, -- small ruby
		{ 7456, chance = 12.86 }, -- noble axe
		{ 3028, chance = 12.86, count = 25 }, -- small diamond
		{ 3008, chance = 12.71 }, -- crystal necklace
		{ 3033, chance = 12.41, count = 25 }, -- small amethyst
		{ 3016, chance = 11.8 }, -- ruby necklace
		{ 3029, chance = 11.65, count = 25 }, -- small sapphire
		{ 821, chance = 11.35 }, -- magma legs
		{ 9057, chance = 11.2, count = 25 }, -- small topaz
		{ 3032, chance = 10.74, count = 25 }, -- small emerald
		{ 3554, chance = 10.74 }, -- steel boots
		{ 8043, chance = 10.59 }, -- focus cape
		{ 3382, chance = 10.14 }, -- crown legs
		{ 8042, chance = 10.14 }, -- spirit cloak
		{ "stone skin amulet", chance = 10 },
		{ 3013, chance = 9.68 }, -- golden amulet
		{ 3371, chance = 9.53 }, -- knight legs
		{ 5954, chance = 9.23, count = 2 }, -- demon horn
		{ 8074, chance = 8.77 }, -- spellbook of mind control
		{ 8075, chance = 8.62 }, -- spellbook of lost souls
		{ 3567, chance = 8.17 }, -- blue robe
		{ 3360, chance = 2.87 }, -- golden armor
		{ 7412, chance = 2.72 }, -- butcher's axe
		{ 7388, chance = 1.97 }, -- vile axe
		{ 8076, chance = 1.36 }, -- spellscroll of prophecies
		{ 7453, chance = 0.61 }, -- executioner
		{ 8098, chance = 0.45 }, -- demonwing axe
		{ 3364, chance = 0.45 }, -- golden legs
		{ 8051, chance = 0.45 }, -- voltage armor
		{ 8090, chance = 0.3 }, -- spellbook of dark mysteries
		{ 3019, chance = 0.15 }, -- demonbone amulet
		{ 3303, chance = 0.1 }, -- great axe
		{ "boots of haste", chance = 0.025 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 98, energy = 98, earth = 98, fire = 98, ["life drain"] = 100, drown = -100, ice = 98, holy = 95, death = 98 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 910 } },
		{ element = "energy", damage = { 250, 819 }, every = 1, chance = 11, length = 8, spread = 3, effect = "purple energy" },
		{ element = "mana drain", damage = { 90, 500 }, chance = 14, radius = 5, effect = "stun" },
		{ element = "fire", damage = { 50, 520 }, every = 1, chance = 11, radius = 5, effect = "fire area", aim = "target" },
		{ element = "life drain", damage = { 0, 150 }, chance = 5, radius = 7, effect = "poff" },
	},

	armor = 70, defense = 65,
	defenses = {
		{ heals = { 400, 900 }, every = 1, chance = 11, effect = "green magic" },
	},
})
