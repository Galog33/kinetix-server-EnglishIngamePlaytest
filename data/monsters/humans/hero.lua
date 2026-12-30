monster("Hero", {
	health = 1400, experience = 1200, speed = 140,
	outfit = { look = 73 },
	corpse = 18134,

	bestiary = {
		number = 73, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "In Hero Cave in Edron, it has many rooms with many kinds of monsters and different amounts of Heroes. Also in Magician Quarter, accompanied by other monsters. Old Fortress.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire" },

	says = {
		"Let's have a fight!",
		"I will sing a tune at your grave.",
		"Have you seen princess Lumelia?",
		"Welcome to my battleground!",
	},

	loot = {
		{ "gold coin", chance = 59.5, count = 100 },
		{ 2815, chance = 45 }, -- scroll
		{ "arrow", chance = 26, count = 13 },
		{ "red rose", chance = 20.45 },
		{ "grapes", chance = 19.85 },
		{ "bow", chance = 13.3 },
		{ "sniper arrow", chance = 11.4, count = 4 },
		{ "meat", chance = 8.2 },
		{ "green tunic", chance = 8 },
		{ "scroll of heroic deeds", chance = 5 },
		{ "wedding ring", chance = 4.91 },
		{ 3003, chance = 2.19 }, -- rope
		{ "red piece of cloth", chance = 2.006 },
		{ 2949, chance = 1.64 }, -- lyre
		{ "two handed sword", chance = 1.5 },
		{ "scarf", chance = 1.11 },
		{ "small notebook", chance = 0.93 },
		{ "war hammer", chance = 0.87 },
		{ "great health potion", chance = 0.72 },
		{ "crown legs", chance = 0.66 },
		{ "fire sword", chance = 0.55 },
		{ "crown armor", chance = 0.49 },
		{ "might ring", chance = 0.47 },
		{ "crown helmet", chance = 0.45 },
		{ "crown shield", chance = 0.28 },
		{ "piggy bank", chance = 0.08 },
	},

	resists = { physical = 10, energy = 40, earth = 50, fire = 30, ice = 10, holy = 50, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 } },
		{ element = "physical", damage = { 0, 120 }, chance = 20, range = 7, missile = "arrow" },
	},

	armor = 35, defense = 40, mitigation = 2.09,
	defenses = {
		{ heals = { 200, 250 }, chance = 20, effect = "blue magic" },
	},
})
