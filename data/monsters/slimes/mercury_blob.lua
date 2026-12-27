monster("Mercury Blob", {
	health = 150, experience = 180, speed = 75,
	outfit = { look = 316 },
	race = "undead",
	corpse = 9048,
	pushes_creatures = false,

	bestiary = {
		number = 515, class = "slime", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Alchemist Quarter.",
	},

	retarget = false,
	steady = 85,
	avoids = { "fire", "energy", "poison" },

	says = { "Crackle" },

	loot = {
		{ "glob of mercury", chance = 18.75 },
	},

	resists = { physical = 10, earth = 65, fire = 10, ["life drain"] = 80, ice = 15, holy = 65, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 75 } },
		{ drunk = 3, chance = 10, range = 7, effect = "stun", missile = "holy" },
		{ element = "energy", damage = { 10, 30 }, chance = 20, range = 7, effect = "energy hit", missile = "energy" },
	},

	armor = 3, defense = 1, mitigation = 0.25,
	defenses = {
		{ heals = { 20, 30 }, chance = 5, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Mercury Blob", chance = 10 },
	},
})
