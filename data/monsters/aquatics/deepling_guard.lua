monster("Deepling Guard", {
	health = 1900, experience = 2100, speed = 135,
	outfit = { look = 442 },
	corpse = 13750,
	pushes_creatures = false,

	bestiary = {
		number = 770, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Fiehonja. During Deeplings stage 1 around 10 spawns exist. Also may spawn during the gemcutting mission. Many more spawns in almost all areas of Deepling stage 2 and 3.",
	},

	flees_below = 20, steady = 70,
	avoids = { "energy", "poison" },
	side = "deepling", fights = { "player", "deathling" },

	shouts = { "QJELL NETA NA!!" },

	loot = {
		{ "gold coin", count = 90 },
		{ "gold coin", count = 90 },
		{ "platinum coin", chance = 70, count = 2 },
		{ "great mana potion", chance = 14.285, count = 3 },
		{ "great health potion", chance = 14.285, count = 3 },
		{ "deepling breaktime snack", chance = 16.666 },
		{ "deepling guard belt buckle", chance = 12.5 },
		{ "eye of a deepling", chance = 10 },
		{ "deepling claw", chance = 9.09 },
		{ "small sapphire", chance = 2.89, count = 3 },
		{ "heavy trident", chance = 1.694 },
		{ "guardian axe", chance = 0.925 },
		{ "deepling squelcher", chance = 0.751 },
		{ "deepling backpack", chance = 0.333 },
		{ "ornate crossbow", chance = 0.362 },
		{ "foxtail", chance = 0.01 },
	},

	resists = { energy = -10, earth = -10, fire = 100, drown = 100, ice = 100, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 }, effect = "blood" },
		{ element = "physical", damage = { 0, 200 }, chance = 20, range = 7, missile = "whirling sword" },
		{ element = "drown", damage = { 100, 150 }, chance = 15, range = 7, effect = "energy loss", missile = "spear" },
	},

	armor = 53, defense = 35, mitigation = 1.57,
	defenses = {
		{ heals = { 100, 200 }, chance = 10, effect = "blue magic" },
	},
})
