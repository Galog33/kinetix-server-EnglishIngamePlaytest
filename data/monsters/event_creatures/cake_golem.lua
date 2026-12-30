monster("Cake Golem", {
	health = 444, experience = 100, speed = 95,
	outfit = { item = 6393 },
	race = "undead",
	corpse = 12141,
	pushes_items = false, pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 680, class = "construct", kills = { 1, 2, 5 }, points = 30, stars = 2, occurrence = "very rare",
		places = "Thais, Carlin, Edron, Darashia and Liberty Bay during A Piece of Cake.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 12143 }, -- sweet and sugary substance
	},

	resists = { physical = 20, energy = 90, earth = 95, fire = 85, ice = 95, holy = 95, death = 85 },
	immune = { "paralysis" },

	-- ASSUMED(15.40): the damage in melee and the chance of each ability
	attacks = {
		{ "melee", damage = { 0, 40 } },
		{ drunk = 10, chance = 10, range = 7, effect = "cake", missile = "cake" },
		{ element = "earth", damage = { 0, 40 }, chance = 15, range = 7, effect = "green rings", missile = "cake" },
	},

	armor = 8, defense = 10, mitigation = 0.64,
	defenses = {
		{ heals = { 0, 100 }, chance = 15, effect = "blue magic" },
	},
})
