monster("Primitive", {
	health = 200, experience = 45, speed = 150,
	outfit = { look = 143, head = 1, body = 1, legs = 1, feet = 1 },
	corpse = 111,

	retarget = { every = 5, chance = 8 },
	flees_below = 5,

	says = {
		"We don't need a future!",
		"I'll rook you all!",
		"They thought they'd beaten us!",
		"You are history!",
		"There can only be one world!",
		"Guido who?",
		"Die noob!",
		"There are no dragons!",
		"I'll quit forever! Again ...",
		"You all are noobs!",
		"Beware of the cyclops!",
		"Just had a disconnect.",
		"Magic is only good for girls!",
		"We'll be back!",
		"I need some vitamins!",
		"Uh, I can't hear anymore. I am deaf!",
		"They've ruined it! I can't cheat anymore!",
		"This world is ours!",
		"Back to the roots!",
		"Kill all magic users!",
	},

	loot = {
		{ "gold coin", chance = 12.5, count = 10 },
		{ "sabre", chance = 10.25 },
		{ "axe", chance = 12.25 },
		{ "studded helmet", chance = 9.5 },
		{ "studded armor", chance = 7 },
		{ "studded shield", chance = 1.2 },
		{ 6570, chance = 0.5 }, -- surprise bag
		{ 6571, chance = 0.5 }, -- surprise bag
	},

	resists = { energy = 100, fire = 100 },

	attacks = {
		{ "melee", damage = { 0, 32 } },
		{ drunk = 10, every = 1, chance = 20, range = 7, missile = "energy" },
		{ element = "fire", damage = 20, every = 1, chance = 34, range = 7, radius = 3, effect = "fire area", missile = "fire", aim = "target" },
		{ becomes = { monster = "primitive", lasts = 10 }, every = 1, chance = 2, radius = 4, effect = "energy loss" },
	},

	armor = 20, defense = 25, mitigation = 0.69,
})
