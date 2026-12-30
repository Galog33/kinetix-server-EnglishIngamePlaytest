monster("Behemoth", {
	health = 4000, experience = 2500, speed = 170,
	outfit = { look = 55 },
	corpse = 5999,

	bestiary = {
		number = 55, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Cyclopolis, deepest part of Tarpit Tomb after the flame, Forbidden Lands, Vandura Mountain, Deeper Banuta, Serpentine Tower (unreachable), deep into the Formorgar Mines, Arena and Zoo Quarter, The Dark Path, Lower Spike, Chyllfroest, Medusa Tower and Underground Glooth Factory (west side).",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	steady = 70,
	avoids = { "energy" },

	says = { "Crush the intruders!", "You're so little!", "Human flesh -  delicious!" },

	loot = {
		{ "gold coin", count = 200 },
		{ "platinum coin", chance = 59.8, count = 5 },
		{ "meat", chance = 30, count = 6 },
		{ "battle stone", chance = 14 },
		{ "double axe", chance = 10.51 },
		{ "assassin star", chance = 9.75, count = 5 },
		{ "small amethyst", chance = 6.38, count = 5 },
		{ "two handed sword", chance = 5.98 },
		{ "great health potion", chance = 5.12 },
		{ "dark armor", chance = 4.37 },
		{ "plate armor", chance = 3.93 },
		{ "crystal necklace", chance = 2.53 },
		{ "perfect behemoth fang", chance = 1.09 },
		{ "giant sword", chance = 1.006 },
		{ "strange symbol", chance = 0.75 },
		{ 3116, chance = 0.67 }, -- big bone
		{ 3456, chance = 0.65 }, -- pick
		{ "behemoth claw", chance = 0.464 },
		{ "steel boots", chance = 0.38 },
		{ 7396, chance = 0.17 }, -- behemoth trophy
		{ 2893, chance = 0.1 }, -- amphora
		{ "crowbar", chance = 0.1 },
		{ "titan axe", chance = 0.09 },
		{ "war axe", chance = 0.05 },
	},

	resists = { physical = 10, energy = 10, earth = 80, fire = 30, ice = -10, holy = 30, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "physical", damage = { 0, 200 }, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 50, defense = 45, mitigation = 2.76,
	defenses = {
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
