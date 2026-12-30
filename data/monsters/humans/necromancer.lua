monster("Necromancer", {
	health = 580, experience = 580, speed = 94,
	outfit = { look = 9 },
	corpse = 18174,

	bestiary = {
		number = 9, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "All the Tombs, Lich Hell, Drefia, Medusa Shield Quest room, Old Fortress, Old Masonry, beneath Fenrock, Cemetery Quarter and Magician Quarter.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy" },

	says = { "Taste the sweetness of death!", "Your corpse will be mine." },

	loot = {
		{ "gold coin", chance = 30.05, count = 90 },
		{ "boots of haste", chance = 0.21 },
		{ "clerical mace", chance = 0.39 },
		{ "skull staff", chance = 0.1 },
		{ "poison arrow", chance = 15, count = 5 },
		{ "mystic turban", chance = 0.5 },
		{ "green mushroom", chance = 1.47 },
		{ "noble axe", chance = 0.01 },
		{ "strong mana potion", chance = 0.3 },
		{ "spellbook of warding", chance = 0.13 },
		{ "book of necromantic rituals", chance = 10.13 },
		{ "necromantic robe", chance = 1.001 },
	},

	resists = { physical = -5, energy = 20, earth = 100, fire = -5, drown = 100, ice = 10, holy = -5, death = 50 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 }, over_time = { condition = "poison", total = 160, every = 4 } },
		{ element = "death", damage = { 10, 120 }, chance = 20, range = 1, effect = "small clouds", missile = "death" },
		{ element = "earth", damage = { 35, 95 }, chance = 20, range = 7, effect = "poison area", missile = "poison" },
	},

	armor = 50, defense = 25, mitigation = 1.65,
	defenses = {
		{ heals = { 42, 68 }, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Ghoul", chance = 15, most = 1 },
		{ "Ghost", chance = 5, most = 1 },
		{ "Mummy", chance = 5, most = 1 },
	},
})
