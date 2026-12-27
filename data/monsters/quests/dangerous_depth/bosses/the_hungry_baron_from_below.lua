monster("The Hungry Baron from Below", {
	description = "The Hungry Baron From Below",
	health = 350000, experience = 40000, speed = 0,
	outfit = { look = 1045 },
	corpse = 27633,
	reward_boss = true,

	says = { "Krrrk!" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	absorbs = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "physical", damage = { 0, 1000 }, chance = 15, radius = 8, effect = "hit area" },
		{ element = "earth", damage = { 0, 1000 }, chance = 15, length = 8, spread = 5, effect = "yellow rings" },
		{ element = "earth", damage = { 0, 1000 }, chance = 15, length = 8, spread = 9, effect = "poff" },
		{ element = "death", damage = { 0, 1000 }, radius = 3, effect = "death area" },
		{ element = "earth", damage = { 0, 1000 }, chance = 15, radius = 5, effect = "small plants" },
	},

	armor = 160, defense = 160,
})
