monster("Bane Bringer", {
	health = 2500, experience = 400, speed = 115,
	outfit = { look = 310 },
	race = "venom",
	corpse = 8953,
	prey = false,

	bestiary = {
		number = 679, class = "plant", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Green Claw Swamp underground, near the big witches' cauldron.",
	},

	retarget = false,

	says = { "You shall not succeed!", "This time we will prevail!" },

	loot = {
		{ 3135, chance = 15.22, count = 96 }, -- wooden trash
		{ "dry piece of wood" },
	},

	resists = { physical = -10, energy = 90, earth = 90, fire = 90, ice = 90, holy = 90, death = 90 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
	},

	armor = 17, mitigation = 0.56,
})
