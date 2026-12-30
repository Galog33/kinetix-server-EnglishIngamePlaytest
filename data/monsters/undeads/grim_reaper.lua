monster("Grim Reaper", {
	health = 3900, experience = 5500, speed = 160,
	outfit = { look = 300, addons = 1 },
	race = "undead",
	corpse = 8127,

	bestiary = {
		number = 465, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Drefia Grim Reaper Dungeons, deep in Drefia Wyrm Lair (after the Medusa Shield Quest), Edron (Hero Cave), Yalahar (Cemetery Quarter), Oramond Dungeon, Abandoned Sewers and optionally in the Demon Oak Quest.",
	},

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	steady = 80,
	avoids = { "fire", "energy" },

	says = { "Death!", "Come a little closer!", "The end is near!" },

	loot = {
		{ "gold coin", chance = 99, count = 263 },
		{ "flask of demonic blood", chance = 35 },
		{ "demonic essence", chance = 10.6 },
		{ "great mana potion", chance = 10 },
		{ "ultimate health potion", chance = 9.6 },
		{ "scythe", chance = 9 },
		{ "mystical hourglass", chance = 5.3 },
		{ "platinum coin", chance = 5.2, count = 4 },
		{ 3046, chance = 4.85 }, -- magic light wand
		{ "dark shield", chance = 3 },
		{ 8896, chance = 2.5 }, -- slightly rusted armor
		{ "orichalcum pearl", chance = 1.4, count = 4 },
		{ "underworld rod", chance = 0.91 },
		{ "nightmare blade", chance = 0.88 },
		{ 6299, chance = 0.33 }, -- death ring
		{ "glacier kilt", chance = 0.33 },
		{ "skullcracker armor", chance = 0.27 },
		{ "stone skin amulet", chance = 0.0384 },
	},

	resists = { physical = 25, energy = -10, earth = 40, fire = -10, ice = 65, holy = -10, death = 80 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 320 } },
		{ element = "physical", damage = { 0, 165 }, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "death", damage = { 350, 720 }, chance = 10, length = 8, effect = "death area" },
		{ element = "physical", damage = { 0, 300 }, chance = 15, length = 7, effect = "explosion" },
		{ element = "death", damage = { 225, 275 }, chance = 10, radius = 4, effect = "death area" },
	},

	armor = 30, defense = 35, mitigation = 1.01,
	defenses = {
		{ heals = { 130, 205 }, chance = 15 },
		{ hastens = { by = 0.45, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
