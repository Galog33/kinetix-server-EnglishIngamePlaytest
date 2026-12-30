monster("Horadron", {
	description = "Horadron",
	health = 30000, experience = 18000, speed = 160,
	outfit = { look = 12, head = 78, body = 80, legs = 110, feet = 77 },
	corpse = 6068,
	reward_boss = true, pushes_items = false,

	retarget = { every = 2, chance = 25 },

	says = {
		"Even I fear the wrath of the princes. And the cold touch of those whom they serve! You are not prepared!",
		"You foolish mortals with you medding you brought the end upon your world!",
		"After all those aeons I smell freedom at last!",
	},

	loot = {
		{ 20062 }, -- cluster of solace
		{ 5954 }, -- demon horn
		{ 6499 }, -- demonic essence
		{ 3031, count = 200 }, -- gold coin
		{ 3035, count = 50 }, -- platinum coin
		{ 20264 }, -- unrealized dream
		{ 8073, chance = 35.9 }, -- spellbook of warding
		{ 3344, chance = 33.33 }, -- beastslayer axe
		{ 3029, chance = 28.21, count = 25 }, -- small sapphire
		{ 3382, chance = 20.51 }, -- crown legs
		{ 3030, chance = 20.51, count = 25 }, -- small ruby
		{ "spellbook of dark mysteries", chance = 18 }, -- ASSUMED(15.40): the chance
		{ 3381, chance = 17.95 }, -- crown armor
		{ 3028, chance = 17.95, count = 25 }, -- small diamond
		{ 3554, chance = 15.38 }, -- steel boots
		{ 9057, chance = 15.38, count = 25 }, -- small topaz
		{ 20063, chance = 13.85 }, -- dream matter
		{ 7456, chance = 12.82 }, -- noble axe
		{ 8074, chance = 10.26 }, -- spellbook of mind control
		{ 3032, chance = 10.26, count = 25 }, -- small emerald
		{ 20276, chance = 5.38 }, -- dream warden mask
		{ 8075, chance = 5.13 }, -- spellbook of lost souls
		{ 3033, chance = 5.13, count = 25 }, -- small amethyst
		{ 7453, chance = 2.56 }, -- executioner
		{ 7388, chance = 2.56 }, -- vile axe
		{ "spellscroll of prophecies", chance = 1.9 }, -- ASSUMED(15.40): the chance
		{ 822, chance = 1.75 }, -- lightning legs
		{ 3371, chance = 1.75 }, -- knight legs
		{ 3360, chance = 1.22 }, -- golden armor
		{ 3567, chance = 1.22 }, -- blue robe
		{ "butcher's axe", chance = 0.9 }, -- ASSUMED(15.40): the chance
		{ 3364, chance = 0.25 }, -- golden legs
		{ 3303, chance = 0.09 }, -- great axe
		{ 8098, chance = 0.09 }, -- demonwing axe
	},

	resists = { physical = 10, energy = 30, earth = 30, fire = 30, ice = 30, holy = -40 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 110, attack = 100 },
		{ element = "earth", damage = { 600, 1000 }, chance = 25, length = 8, effect = "poison hit" },
		{ element = "earth", damage = { 600, 1000 }, chance = 25, length = 8, effect = "poison hit" },
		{ element = "earth", damage = { 100, 235 }, chance = 30, range = 7, effect = "poison hit", missile = "poison" },
		{ element = "earth", damage = { 100, 250 }, chance = 25, radius = 3, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 300, 450 }, every = 2 }, chance = 25, radius = 3, effect = "poison hit" },
	},

	armor = 72, defense = 65,
	defenses = {
		{ heals = { 400, 700 }, chance = 35 },
	},

	summons = {
		most = 2,
		{ "Defiler", chance = 12 },
	},
})
