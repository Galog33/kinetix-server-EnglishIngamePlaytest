monster("Lovely Souleater", {
	name = "Lonely Souleater",
	health = 1100, experience = 1300, speed = 105,
	outfit = { look = 355 },
	race = "undead",
	corpse = 11675,

	retarget = { every = 2, chance = 5 },

	says = { "Life is such a fickle thing!", "I will devour your soul.", "Souuuls!", "I will feed on you.", "Aaaahh" },

	loot = {
		{ 11681, chance = 1.99 }, -- ectoplasmic sushi
		{ 11679, chance = 0.02 }, -- souleater trophy
		{ 3031, chance = 88.06, count = 200 }, -- gold coin
		{ 11680, chance = 15.06 }, -- lizard essence
		{ 238, chance = 7.96 }, -- great mana potion
		{ 7643, chance = 9.4 }, -- ultimate health potion
		{ 3035, chance = 49.61, count = 6 }, -- platinum coin
		{ 3073, chance = 0.91 }, -- wand of cosmic energy
		{ 3069, chance = 0.98 }, -- necrotic rod
		{ 6299, chance = 0.33 }, -- death ring
		{ 5884, chance = 0.14 }, -- spirit container
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 60 },
		{ "souleater drown", chance = 9 },
		{ element = "ice", damage = { 50, 100 }, chance = 8, radius = 1, effect = "ice attack", missile = "ice", aim = "target" },
		{ element = "life drain", damage = { 10, 60 }, chance = 14, radius = 4, effect = "red magic" },
		{ "souleater wave", damage = { 100, 210 }, chance = 12 },
	},

	armor = 25, defense = 20,
	defenses = {
		{ invisible = 10, chance = 12, effect = "poff" },
		{ heals = { 130, 205 }, chance = 16, effect = "red magic" },
	},
})
