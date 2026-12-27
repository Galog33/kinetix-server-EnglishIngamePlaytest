monster("Mean Maw", {
	health = 24000, experience = 32500, speed = 130,
	outfit = { look = 1294 },
	race = "undead",
	pushes_creatures = false,

	retarget = false,

	says = { "Bling.", "Clank." },

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "earth", damage = { 550, 1100 }, chance = 15, length = 5, spread = 3, effect = "groundshaker" },
		{ element = "energy", damage = { 400, 1000 }, chance = 10, radius = 7, effect = "big clouds" },
		{ element = "ice", damage = { 550, 1000 }, chance = 20, range = 7, effect = "ice attack", missile = "snowball" },
		{ element = "ice", damage = { 300, 700 }, chance = 25, range = 7, radius = 5, effect = "ice area", missile = "ice", aim = "target" },
		-- Fear
		-- Chain: const_me-> CONST_ME_ICEATTACK, combat_t->COMBAT_ICEDAMAGE
	},

	armor = 100, defense = 80,
})
