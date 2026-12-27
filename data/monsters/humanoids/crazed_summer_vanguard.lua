monster("Crazed Summer Vanguard", {
	health = 5500, experience = 5000, speed = 195,
	outfit = { look = 1137, head = 114, body = 93, legs = 3, feet = 83, addons = 1 },
	corpse = 30077,

	bestiary = {
		number = 1732, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Court of Summer, Dream Labyrinth.",
	},

	says = { "I see colours, all colours! Or are these just illusions?", "La di da di doo!!" },

	loot = {
		{ "platinum coin", chance = 85, count = 13 },
		{ "elven astral observer", chance = 30, count = 2 },
		{ "dream essence egg", chance = 8.6 },
		{ "belted cape", chance = 9.5 },
		{ "two handed sword", chance = 7.4 },
		{ "seeds", chance = 8.6 },
		{ 3307, chance = 6.8 }, -- scimitar
		{ "knife", chance = 6.6 },
		{ "dragon necklace", chance = 7.15 },
		{ "magma amulet", chance = 5.5 },
		{ "wand of dragonbreath", chance = 4.8 },
		{ "wand of draconia", chance = 4.8 },
		{ "magma boots", chance = 2.9 },
		{ "sun fruit", chance = 0.9 },
		{ "bullseye potion", chance = 0.3 },
	},

	resists = { fire = 50, ice = -30, holy = 20 },
	reflects = { fire = 70 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "fire", damage = { 100, 300 }, every = 2.5, chance = 15, length = 3, effect = "fire area" },
		{ element = "fire", damage = { 100, 300 }, every = 3, chance = 15, radius = 1, effect = "fire area" },
		{ element = "fire", damage = { 250, 300 }, every = 3.5, chance = 20, range = 7, missile = "fire" },
		{ element = "life drain", damage = { 100, 300 }, every = 4, chance = 20, radius = 3, effect = "explosion hit", aim = "target" },
		{ "sparks chain", damage = { 100, 250 }, every = 4.5, chance = 20, range = 3 },
	},

	armor = 77, defense = 20, mitigation = 2.05,
})
