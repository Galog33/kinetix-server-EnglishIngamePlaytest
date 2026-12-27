monster("Kraknaknork", {
	description = "Kraknaknork",
	health = 80, experience = 300, speed = 90,
	outfit = { look = 6 },
	corpse = 5978,
	pushes_creatures = false,

	distance = 4, flees_below = 23,
	avoids = { "fire", "energy", "poison" },

	says = { "KRAK ORC DEMON", "???!!!", "Grak brrretz gulu." },

	loot = {
		{ "gold coin", chance = 95, count = 15 },
		{ "orc leather", chance = 4.3 },
	},

	attacks = {
		{ "melee", damage = { 0, 10 }, over_time = { condition = "poison", total = 5, every = 4 } },
		{ "kraknaknork ice wave", damage = { 1, 15 }, chance = 10 },
		{ "kraknaknork poison wave", damage = { 1, 10 }, chance = 10 },
		{ "kraknaknork explosion wave", damage = { 0, 12 }, chance = 10 },
		{ element = "physical", damage = { 0, 8 }, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ slows = { by = 0.1, lasts = 20 }, every = 1, chance = 6, range = 7, effect = "red magic" },
		{ becomes = { monster = "Sheep", lasts = 3 }, chance = 10, range = 7 },
	},

	armor = 5, defense = 5,

	summons = {
		most = 1,
		{ "Weakened Demon", chance = 20 },
	},
})
