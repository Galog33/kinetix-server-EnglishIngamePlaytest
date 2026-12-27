monster("Quara Looter", {
	health = 11500, experience = 8650, speed = 210,
	outfit = { look = 1741 },
	race = "undead",
	corpse = 48277,

	bestiary = {
		number = 2543, class = "aquatic", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Podzilla Bottom, Podzilla Underwater",
	},

	retarget = { every = 2, chance = 11 },
	prefers = { nearest = 100 },
	distance = 3,

	says = { "Krrrck!", "Tchky!", "<splatter>" },

	loot = {
		{ "Amber Souvenir", chance = 7.04 },
		{ "Resinous Fish Fin", chance = 6.46 },
		{ 3039, chance = 4.34 }, -- red gem
		{ 3041, chance = 2.7 }, -- blue gem
		{ "Glacier Kilt", chance = 0.94 },
		{ "Necklace of the Deep", chance = 0.82 },
		{ "Crystal Crossbow", chance = 0.47 },
		{ "Rift Lance", chance = 0.35 },
		{ "Mantassin Tail", chance = 0.23 },
		{ "platinum coin", chance = 10, count = 25 },
		{ "Glacier Robe", chance = 1 },
		{ "Preserved Light Blue Seed", chance = 0.11 },
		{ "Preserved Purple Seed", chance = 0.11 },
		{ "Preserved Violet Seed", chance = 0.11 },
	},

	resists = { physical = 5, energy = -15, earth = -10, fire = 20, holy = 10, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 450 } },
		{ element = "ice", damage = { 400, 750 }, chance = 35, range = 7, effect = "ice attack", missile = "shiver arrow" },
		{ "quarasmallicering", chance = 16 },
		{ "podzillaphyschain", chance = 15 },
	},

	armor = 95, defense = 95, mitigation = 2.75,
	defenses = {
		{ heals = { 600, 800 }, chance = 7, effect = "blue magic" },
	},
})
