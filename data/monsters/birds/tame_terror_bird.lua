monster("Tame Terror Bird", {
	health = 300, experience = 0, speed = 106,
	outfit = { look = 218 },
	corpse = 6057,
	mana = 490, convinceable = true, hostile = false,

	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy", "poison" },

	says = { "Carrah! Carrah!", "Gruuuh Gruuuh." },
	shouts = { "CRAAAHHH!" },

	loot = {
		{ "meat", chance = 48.55, count = 3 },
		{ "worm", chance = 9.54, count = 3 },
	},

	attacks = {
		{ "melee", damage = { 0, 90 } },
	},

	armor = 13, defense = 13, mitigation = 0.86,
})
