monster("Rootthing Amber Shaper", {
	health = 15000, experience = 12400, speed = 185,
	outfit = { look = 1762 },
	race = "venom",
	corpse = 48402,
	pushes_creatures = false,

	bestiary = {
		number = 2539, class = "plant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Podzilla Stalk",
	},

	says = { "KNARR!", "RATTLE!", "CROAK!" },

	loot = {
		{ "gold coin", count = 200 },
		{ "platinum coin", chance = 88.01, count = 37 },
		{ "demon root", chance = 6.84 },
		{ "amber sickle", chance = 5.98 },
		{ "resin parasite", chance = 5.98 },
		{ "crystal coin", chance = 2.56 },
		{ "wooden spellbook", chance = 2.56 },
		{ "amber", chance = 1.71 },
		{ "amber staff", chance = 0.85 },
		{ "jade hammer", chance = 0.85 },
		{ "skull helmet", chance = 1.31 },
		{ "amber with a bug", chance = 1.11 },
		{ "amber with a dragonfly", chance = 1.11 },
		{ "Preserved Pink Seed", chance = 0.11 },
		{ "Preserved Red Seed", chance = 0.11 },
		{ "Preserved Yellow Seed", chance = 0.11 },
		{ "Preserved Dark Seed", chance = 0.11 },
	},

	resists = { physical = 5, energy = 25, earth = 100, fire = -5, ice = -5, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "earth", damage = { 550, 750 }, chance = 20, effect = "small plants" },
		{ element = "physical", damage = { 600, 800 }, every = 2.5, chance = 17, radius = 2, effect = "stones", aim = "target" },
		{ "rotthingshaper", chance = 18 },
		{ "poison chain", damage = { 600, 900 }, chance = 15 },
	},

	armor = 100, defense = 100, mitigation = 2.75,
	defenses = {
		{ heals = { 500, 800 }, chance = 15, effect = "green magic" },
	},
})
