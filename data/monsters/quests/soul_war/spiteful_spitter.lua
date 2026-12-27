monster("Spiteful Spitter", {
	health = 28000, experience = 24960, speed = 125,
	outfit = { look = 1295 },
	race = "undead",
	pushes_creatures = false,

	retarget = false,

	says = { "Power up!", "Shocked to meet you.", "You should be more positive!" },

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 } },
		{ element = "energy", damage = { 800, 1300 }, every = 4, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "energy", damage = { 400, 750 }, every = 3, chance = 20, radius = 4, effect = "energy hit" },
		{ element = "holy", damage = { 600, 1000 }, chance = 14, range = 7, effect = "holy", missile = "spectral bolt" },
		{ element = "holy", damage = { 600, 1000 }, chance = 24, range = 7, radius = 3, effect = "groundshaker", missile = "small holy", aim = "target" },
	},

	armor = 107, defense = 90,

	on_think = function(monster, interval)
		monster:tryTeleportToPlayer("You have been chosen for a harvest!")
	end,
})
