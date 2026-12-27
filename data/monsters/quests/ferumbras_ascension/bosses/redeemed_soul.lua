monster("Redeemed Soul", {
	health = 250, experience = 0, speed = 70,
	outfit = { look = 714 },
	race = "undead",
	corpse = 21978,
	illusionable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1138, class = "magical", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Tainted Caves in the Green Claw Swamp (under the right conditions).",
	},

	retarget = false,
	flees_below = 250,
	avoids = { "fire", "energy", "poison" },

	says = { "Ting-a-ling.", "Free ... finally." },

	resists = { physical = 60, energy = 20, holy = 100 },
	immune = { "paralysis" },

	armor = 12, defense = 15, mitigation = 0.64,
	defenses = {
		{ hastens = { by = 0.24, lasts = 20 }, chance = 8, effect = "green magic" },
		{ heals = { 200, 250 }, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
