monster("Minotaur Amazon", {
	health = 2600, experience = 2200, speed = 125,
	outfit = { look = 608 },
	corpse = 21000,
	illusionable = true,

	bestiary = {
		number = 1045, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Underground Glooth Factory, Oramond Minotaur Camp, Oramond Dungeon",
	},

	retarget = { every = 2, chance = 11 },
	prefers = { nearest = 100 },
	distance = 4, flees_below = 260,

	says = { "I'll protect the herd!", "Never surrender!", "You won't hurt us!" },

	loot = {
		{ 3031, count = 196 }, -- gold coin
		{ 3035, chance = 62.08, count = 3 }, -- platinum coin
		{ 3582, chance = 60.78 }, -- ham
		{ 21204, chance = 19.83 }, -- cowbell
		{ 5878, chance = 17.95 }, -- minotaur leather
		{ 239, chance = 7.67 }, -- great health potion
		{ 238, chance = 7.38 }, -- great mana potion
		{ 3577, chance = 7.02 }, -- meat
		{ 3030, chance = 5.5, count = 2 }, -- small ruby
		{ 9057, chance = 5.27, count = 2 }, -- small topaz
		{ 11472, chance = 5.09, count = 2 }, -- minotaur horn
		{ 3033, chance = 4.9, count = 2 }, -- small amethyst
		{ 3032, chance = 4.05, count = 2 }, -- small emerald
		{ 21175, chance = 3.84 }, -- mino shield
		{ 7368, chance = 3.04, count = 5 }, -- assassin star
		{ 3098, chance = 3.04 }, -- ring of healing
		{ 21174, chance = 1.74 }, -- mino lance
		{ 3037, chance = 0.87 }, -- yellow gem
		{ 3081, chance = 0.85 }, -- stone skin amulet
		{ 7443, chance = 0.72 }, -- bullseye potion
		{ 5911, chance = 0.71 }, -- red piece of cloth
		{ 3369, chance = 0.677 }, -- warrior helmet
		{ 9058, chance = 0.658 }, -- gold ingot
		{ 3039, chance = 0.43 }, -- red gem
		{ 7401, chance = 0.286 }, -- minotaur trophy
	},

	resists = { energy = -10, fire = -5, ice = 5, holy = 10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 50 },
		{ element = "mana drain", damage = { 50, 305 }, chance = 10, length = 8, effect = "red magic" },
		{ element = "life drain", damage = { 50, 150 }, chance = 16, radius = 4, effect = "red magic" },
		{ element = "physical", damage = { 0, 150 }, chance = 22, range = 7, effect = "explosion", missile = "hunting spear" },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 300, 400 }, every = 2 }, chance = 40, radius = 4, effect = "blood", missile = "throwing knife", aim = "target" },
		{ "minotaur amazon paralyze", chance = 15 },
	},

	armor = 37, defense = 35, mitigation = 1.87,
})
