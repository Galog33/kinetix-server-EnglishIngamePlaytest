monster("Soul Sphere", {
	health = 10000, experience = 0, speed = 0,
	outfit = { look = 979 },

	retarget = false,
	prefers = { nearest = 100 },

	resists = { energy = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 500, 1000 } },
	},

	armor = 90, defense = 80, mitigation = 0.51,
})
