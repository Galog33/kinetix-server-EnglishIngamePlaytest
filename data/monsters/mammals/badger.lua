monster("Badger", {
	health = 23, experience = 5, speed = 70,
	outfit = { look = 105 },
	corpse = 6034,
	pushes_items = false, pushable = true, mana = 200, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 105, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Hrodmir, southern Tiquanda, unannounced raid in Ab'Dendriel and Edron.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 10299, chance = 10.23 }, -- badger fur
		{ "beetroot", chance = 40.71 },
		{ "acorn", chance = 5.13 },
	},

	attacks = {
		{ "melee", damage = { 0, 12 } },
	},

	armor = 1, defense = 5, mitigation = 0.12,
})
