monster("Cyclops", {
	health = 260, experience = 150, speed = 95,
	outfit = { look = 22 },
	corpse = 5962,
	mana = 490, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 22, class = "giant", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Plains of Havoc, Mount Sternum, Femor Hills, Cyclops Camp, Cyclopolis, Ancient Temple, Shadowthorn, Orc Fort, Mistrock, Foreigner Quarter, Outlaw Camp and in the Cyclops version of the Forsaken Mine. ",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy", "poison" },

	says = { "Human, uh whil dyh!", "Youh ah trak!", "Let da mashing begin!", "Toks utat.", "Il lorstok human!" },

	loot = {
		{ "gold coin", chance = 82, count = 47 },
		{ "meat", chance = 30.07 },
		{ "short sword", chance = 8 },
		{ "cyclops toe", chance = 4.93 },
		{ "plate shield", chance = 2.5 },
		{ 23986, chance = 2.09 }, -- heavy old tome
		{ "battle shield", chance = 1.4 },
		{ "halberd", chance = 1.003 },
		{ "dark helmet", chance = 0.22 },
		{ "health potion", chance = 0.21 },
		{ 3012, chance = 0.19 }, -- wolf tooth chain
		{ 3093, chance = 0.09 }, -- club ring
		{ 7398, chance = 0.08 }, -- cyclops trophy
	},

	resists = { energy = 25, earth = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 105 } },
	},

	armor = 17, defense = 20, mitigation = 0.97,
})
